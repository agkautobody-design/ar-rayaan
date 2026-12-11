import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:http/http.dart' as http;

import '../../places/domain/jumuah_time.dart';

/// A masjid from open map data.
class Mosque {
  final String name;
  final double lat, lon;
  final String? addr, website, phone, denomination, hours;

  /// Friday rules from the OpenStreetMap `service_times` tag, as written.
  final String? jumuah;
  final bool wheelchair;
  const Mosque({
    required this.name,
    required this.lat,
    required this.lon,
    this.addr,
    this.website,
    this.phone,
    this.denomination,
    this.hours,
    this.jumuah,
    this.wheelchair = false,
  });
}

/// Straight-line distance in metres.
double masjidDistanceMeters(double a1, double o1, double a2, double o2) {
  const double r = 6371000.0;
  double rad(double d) => d * math.pi / 180;
  final double dLa = rad(a2 - a1), dLo = rad(o2 - o1);
  final double h = math.sin(dLa / 2) * math.sin(dLa / 2) +
      math.cos(rad(a1)) *
          math.cos(rad(a2)) *
          math.sin(dLo / 2) *
          math.sin(dLo / 2);
  return 2 * r * math.asin(math.sqrt(h));
}

/// What a search produced. Exactly one of [mosques] / [foods] is used.
class MapSearchOutcome {
  final List<Mosque> mosques;
  final List<Map<String, dynamic>> foods;

  /// True when Overpass failed everywhere and the Nominatim backup answered.
  final bool fromBackup;
  const MapSearchOutcome({
    this.mosques = const <Mosque>[],
    this.foods = const <Map<String, dynamic>>[],
    this.fromBackup = false,
  });
}

/// Every source failed. [reason] is a short, reportable line.
class MapSearchFailure implements Exception {
  final String reason;
  const MapSearchFailure(this.reason);
  @override
  String toString() => 'MapSearchFailure($reason)';
}

const List<String> kOverpassServers = <String>[
  'https://overpass-api.de/api/interpreter',
  'https://overpass.private.coffee/api/interpreter',
  'https://overpass.kumi.systems/api/interpreter',
  'https://overpass.openstreetmap.fr/api/interpreter',
  'https://overpass.nchc.org.tw/api/interpreter',
];

/// Runs every task at once; the first to finish without throwing wins and the
/// rest are ignored. If all throw, [MapSearchFailure] lists why.
Future<T> firstSuccess<T>(
  List<Future<T> Function()> tasks,
  String Function(Object error) describe,
) {
  final Completer<T> done = Completer<T>();
  final List<String> reasons = <String>[];
  int pending = tasks.length;
  if (pending == 0) {
    return Future<T>.error(const MapSearchFailure('no servers'));
  }
  for (final Future<T> Function() task in tasks) {
    Future<T> run;
    try {
      run = task();
    } catch (e) {
      run = Future<T>.error(e);
    }
    unawaited(run.then((T v) {
      if (!done.isCompleted) done.complete(v);
    }, onError: (Object e) {
      reasons.add(describe(e));
      pending--;
      if (pending == 0 && !done.isCompleted) {
        done.completeError(MapSearchFailure(reasons.toSet().join(', ')));
      }
    }));
  }
  return done.future;
}

String _describe(Object e) {
  if (e is TimeoutException) return 'timed out';
  if (e is _HttpStatus) return 'HTTP ${e.code}';
  if (e is _BadAnswer) return e.what;
  if (e is FormatException) return 'unreadable answer';
  return 'connection blocked';
}

class _HttpStatus implements Exception {
  final int code;
  const _HttpStatus(this.code);
}

class _BadAnswer implements Exception {
  final String what;
  const _BadAnswer(this.what);
}

double? _num(Object? v) => v is num ? v.toDouble() : null;

/// The Overpass query: light on purpose, so busy public servers answer.
///
/// Mosques: every Muslim place of worship, whatever its denomination (the
/// tag is never filtered on), plus anything mapped as a mosque building —
/// some mappers tag only that. Halal food: a diet:halal tag with any value
/// but "no" (yes, only, certified...), plus places whose cuisine says halal;
/// community tagging is sparse, so the net is cast wide.
String masjidOverpassQuery({
  required double lat,
  required double lon,
  required bool food,
  required int radius,
}) {
  final String body = food
      ? 'nwr["diet:halal"]["diet:halal"!="no"](around:$radius,$lat,$lon);'
          'nwr["cuisine"~"halal",i](around:$radius,$lat,$lon);'
      : 'nwr["amenity"="place_of_worship"]["religion"="muslim"]'
          '(around:$radius,$lat,$lon);'
          'nwr["building"="mosque"](around:$radius,$lat,$lon);';
  return '[out:json][timeout:15];($body);out center 100;';
}

/// The words the Nominatim backup is asked, most specific first. One word
/// alone misses much: "mosque" finds no "Masjid ..." and no "... Islamic
/// Centre"; "halal restaurant" finds no "Halal Meat & Groceries".
const List<String> kNominatimMosqueTerms = <String>[
  'mosque',
  'masjid',
  'islamic center',
  'islamic centre',
];
const List<String> kNominatimFoodTerms = <String>[
  'halal restaurant',
  'halal food',
  'halal',
];

/// Searches open map data near a point. Overpass servers are asked in
/// parallel; if all fail, Nominatim (a separate service) is tried, once per
/// backup term. Throws [MapSearchFailure] only when everything failed.
Future<MapSearchOutcome> searchNearby({
  required http.Client client,
  required double lat,
  required double lon,
  required bool food,
  List<String> servers = kOverpassServers,
  String nominatimBase = 'https://nominatim.openstreetmap.org/search',
  Duration timeout = const Duration(seconds: 20),

  /// Pause between the backup's term lookups: Nominatim's usage policy is
  /// one request a second. Zero in tests.
  Duration nominatimGap = const Duration(milliseconds: 1100),
}) async {
  String reason = '';
  try {
    // Widening rings: a dense city answers at 4 km; a spread-out town may
    // need 25 km before a single masjid or halal shop is in reach.
    for (final int radius in <int>[4000, 12000, 25000]) {
      final String query = masjidOverpassQuery(
        lat: lat,
        lon: lon,
        food: food,
        radius: radius,
      );
      final List<dynamic> els = await firstSuccess<List<dynamic>>(
        <Future<List<dynamic>> Function()>[
          for (final String s in servers)
            () => _overpass(client, s, query, timeout),
        ],
        _describe,
      );
      final MapSearchOutcome out = _fromOverpass(els, lat, lon, food);
      if (out.mosques.isNotEmpty || out.foods.isNotEmpty) return out;
    }
    // Overpass answered, three times, with nothing: a real empty result.
    return const MapSearchOutcome();
  } on MapSearchFailure catch (e) {
    reason = e.reason;
  }
  try {
    return await _nominatim(
        client, nominatimBase, lat, lon, food, timeout, nominatimGap);
  } catch (e) {
    final String backup = e is MapSearchFailure ? e.reason : _describe(e);
    throw MapSearchFailure('Overpass: $reason; backup: $backup');
  }
}

Future<List<dynamic>> _overpass(
  http.Client client,
  String server,
  String query,
  Duration timeout,
) async {
  // A plain form POST: no custom headers, so browsers send no preflight.
  final http.Response res = await client
      .post(Uri.parse(server), body: <String, String>{'data': query})
      .timeout(timeout);
  if (res.statusCode != 200) throw _HttpStatus(res.statusCode);
  final Object? decoded = json.decode(res.body);
  if (decoded is! Map<String, dynamic>) {
    throw const _BadAnswer('unreadable answer');
  }
  final Object? els = decoded['elements'];
  final Object? remark = decoded['remark'];
  // Overloaded servers can answer 200 with an empty list and a remark.
  if (els is! List<dynamic> ||
      (els.isEmpty && remark is String && remark.contains('error'))) {
    throw const _BadAnswer('server busy');
  }
  return els;
}

MapSearchOutcome _fromOverpass(
  List<dynamic> els,
  double lat,
  double lon,
  bool food,
) {
  if (!food) {
    final List<Mosque> out = <Mosque>[];
    for (final dynamic e in els) {
      if (e is! Map<String, dynamic>) continue;
      final Map<String, dynamic> tags =
          (e['tags'] as Map<dynamic, dynamic>?)?.cast<String, dynamic>() ??
              <String, dynamic>{};
      final double? la = _num(e['lat'] ?? (e['center'] as Map?)?['lat']);
      final double? lo = _num(e['lon'] ?? (e['center'] as Map?)?['lon']);
      if (la == null || lo == null) continue;
      final String? addr = tags['addr:street'] != null
          ? '${tags['addr:housenumber'] ?? ''} ${tags['addr:street']}, '
                  '${tags['addr:city'] ?? ''}'
              .trim()
          : null;
      out.add(Mosque(
        name: tags['name'] as String? ?? 'Masjid',
        lat: la,
        lon: lo,
        addr: addr?.isEmpty == true ? null : addr,
        website:
            tags['website'] as String? ?? tags['contact:website'] as String?,
        phone: tags['phone'] as String? ?? tags['contact:phone'] as String?,
        denomination: tags['denomination'] as String?,
        hours: tags['opening_hours'] as String?,
        jumuah: JumuahPolicy.fromServiceTimes(tags['service_times'] as String?),
        wheelchair: tags['wheelchair'] == 'yes',
      ));
    }
    return MapSearchOutcome(mosques: _nearestMosques(out, lat, lon));
  }
  final List<Map<String, dynamic>> foods = <Map<String, dynamic>>[];
  for (final dynamic e in els) {
    if (e is! Map<String, dynamic>) continue;
    final Map<String, dynamic> m =
        (e['tags'] as Map<dynamic, dynamic>?)?.cast<String, dynamic>() ??
            <String, dynamic>{};
    final double? la = _num(e['lat'] ?? (e['center'] as Map?)?['lat']);
    final double? lo = _num(e['lon'] ?? (e['center'] as Map?)?['lon']);
    if (la == null || lo == null) continue;
    foods.add(<String, dynamic>{
      'name': m['name'] ?? 'Restaurant',
      'lat': la,
      'lon': lo,
      'cuisine': m['cuisine'],
      'addr': m['addr:street'],
      'phone': m['phone'],
      'website': m['website'],
      'only': m['diet:halal'] == 'only',
    });
  }
  return MapSearchOutcome(foods: _nearestFoods(foods, lat, lon));
}

List<Mosque> _nearestMosques(List<Mosque> l, double lat, double lon) {
  l.sort((a, b) => masjidDistanceMeters(lat, lon, a.lat, a.lon)
      .compareTo(masjidDistanceMeters(lat, lon, b.lat, b.lon)));
  return l.take(50).toList();
}

List<Map<String, dynamic>> _nearestFoods(
  List<Map<String, dynamic>> l,
  double lat,
  double lon,
) {
  l.sort((a, b) => masjidDistanceMeters(
          lat, lon, a['lat'] as double, a['lon'] as double)
      .compareTo(masjidDistanceMeters(
          lat, lon, b['lat'] as double, b['lon'] as double)));
  return l.take(50).toList();
}

Future<MapSearchOutcome> _nominatim(
  http.Client client,
  String base,
  double lat,
  double lon,
  bool food,
  Duration timeout,
  Duration gap,
) async {
  // About 13 km each way; longitude degrees shrink away from the equator.
  const double dLat = 0.12;
  final double dLon =
      dLat / math.max(0.2, math.cos(lat * math.pi / 180));
  final String viewbox = '${lon - dLon},${lat + dLat},'
      '${lon + dLon},${lat - dLat}';
  final List<String> terms = food ? kNominatimFoodTerms : kNominatimMosqueTerms;

  final List<Mosque> mosques = <Mosque>[];
  final List<Map<String, dynamic>> foods = <Map<String, dynamic>>[];
  // The same place often answers several terms; keep the first sighting.
  final Set<String> seen = <String>{};
  Object? lastError;
  var answered = 0;

  for (int i = 0; i < terms.length; i++) {
    if (i > 0 && gap > Duration.zero) await Future<void>.delayed(gap);
    final Uri uri = Uri.parse(base).replace(queryParameters: <String, String>{
      'format': 'jsonv2',
      'q': terms[i],
      'viewbox': viewbox,
      'bounded': '1',
      'limit': '40',
      'addressdetails': '1',
      'extratags': '1',
    });
    Object? decoded;
    try {
      final http.Response res = await client.get(uri).timeout(timeout);
      if (res.statusCode != 200) throw _HttpStatus(res.statusCode);
      decoded = json.decode(res.body);
      if (decoded is! List<dynamic>) throw const _BadAnswer('unreadable answer');
    } catch (e) {
      // One term failing (busy, blocked) must not sink the others.
      lastError = e;
      continue;
    }
    answered++;
    for (final dynamic e in decoded) {
      if (e is! Map<String, dynamic>) continue;
      final double? la = double.tryParse('${e['lat']}');
      final double? lo = double.tryParse('${e['lon']}');
      if (la == null || lo == null) continue;
      if (!seen.add('${la.toStringAsFixed(3)},${lo.toStringAsFixed(3)}')) {
        continue;
      }
      final Map<String, dynamic> extra =
          (e['extratags'] as Map<dynamic, dynamic>?)?.cast<String, dynamic>() ??
              <String, dynamic>{};
      final Map<String, dynamic> a =
          (e['address'] as Map<dynamic, dynamic>?)?.cast<String, dynamic>() ??
              <String, dynamic>{};
      final String? name = (e['name'] as String?)?.trim();
      final String? road = a['road'] as String?;
      final String? city = (a['city'] ?? a['town'] ?? a['village']) as String?;
      final String? addr = road == null
          ? null
          : '${a['house_number'] ?? ''} $road${city == null ? '' : ', $city'}'
              .trim();
      if (food) {
        foods.add(<String, dynamic>{
          'name': (name == null || name.isEmpty) ? 'Restaurant' : name,
          'lat': la,
          'lon': lo,
          'cuisine': extra['cuisine'],
          'addr': road,
          'phone': extra['phone'],
          'website': extra['website'],
          'only': extra['diet:halal'] == 'only',
        });
      } else {
        mosques.add(Mosque(
          name: (name == null || name.isEmpty) ? 'Masjid' : name,
          lat: la,
          lon: lo,
          addr: addr,
          website: (extra['website'] ?? extra['contact:website']) as String?,
          phone: (extra['phone'] ?? extra['contact:phone']) as String?,
          denomination: extra['denomination'] as String?,
          hours: extra['opening_hours'] as String?,
          jumuah:
              JumuahPolicy.fromServiceTimes(extra['service_times'] as String?),
          wheelchair: extra['wheelchair'] == 'yes',
        ));
      }
    }
  }
  if (answered == 0) {
    // Every term failed: report why (the last error speaks for all of them).
    if (lastError is Exception) throw lastError;
    throw const _BadAnswer('unreadable answer');
  }
  return MapSearchOutcome(
    mosques: _nearestMosques(mosques, lat, lon),
    foods: _nearestFoods(foods, lat, lon),
    fromBackup: true,
  );
}

/// A business or place looked up by its name near ([lat], [lon]), for when
/// someone types "Cafe Zauq" instead of a city. Each answer has the same
/// keys as a food result ('name', 'lat', 'lon', 'cuisine', 'addr', 'phone',
/// 'website', 'only'). Only answers within [maxMeters] are kept, nearest
/// first, at most eight. Throws [MapSearchFailure] when the lookup fails.
Future<List<Map<String, dynamic>>> searchByName(
  http.Client client,
  String name,
  double lat,
  double lon, {
  double maxMeters = 60000,
  Duration timeout = const Duration(seconds: 10),
}) async {
  const double d = 0.6;
  final double dLon = d / math.max(0.2, math.cos(lat * math.pi / 180));
  final Uri uri = Uri.parse('https://nominatim.openstreetmap.org/search')
      .replace(queryParameters: <String, String>{
    'format': 'jsonv2',
    'q': name.trim(),
    'viewbox': '${lon - dLon},${lat + d},${lon + dLon},${lat - d}',
    'bounded': '0',
    'limit': '20',
    'addressdetails': '1',
    'extratags': '1',
  });
  final http.Response res = await client.get(uri).timeout(timeout);
  if (res.statusCode != 200) throw const MapSearchFailure('name lookup failed');
  final dynamic decoded = json.decode(res.body);
  if (decoded is! List<dynamic>) {
    throw const MapSearchFailure('unreadable answer');
  }
  return namedPlacesFrom(decoded, lat, lon, maxMeters: maxMeters);
}

/// Turns a Nominatim answer into food-shaped results near ([lat], [lon]).
List<Map<String, dynamic>> namedPlacesFrom(
  List<dynamic> raw,
  double lat,
  double lon, {
  double maxMeters = 60000,
}) {
  final List<Map<String, dynamic>> out = <Map<String, dynamic>>[];
  final Set<String> seen = <String>{};
  for (final dynamic e in raw) {
    if (e is! Map) continue;
    final double? la = double.tryParse('${e['lat']}');
    final double? lo = double.tryParse('${e['lon']}');
    if (la == null || lo == null) continue;
    if (masjidDistanceMeters(lat, lon, la, lo) > maxMeters) continue;
    if (!seen.add('${la.toStringAsFixed(4)},${lo.toStringAsFixed(4)}')) {
      continue;
    }
    final Map<String, dynamic> extra =
        (e['extratags'] as Map<dynamic, dynamic>?)?.cast<String, dynamic>() ??
            <String, dynamic>{};
    final Map<String, dynamic> a =
        (e['address'] as Map<dynamic, dynamic>?)?.cast<String, dynamic>() ??
            <String, dynamic>{};
    final String? nm = (e['name'] as String?)?.trim();
    final String? road = a['road'] as String?;
    out.add(<String, dynamic>{
      'name': (nm == null || nm.isEmpty) ? 'Place' : nm,
      'lat': la,
      'lon': lo,
      'cuisine': extra['cuisine'],
      'addr': road == null
          ? null
          : '${a['house_number'] ?? ''} $road'.trim(),
      'phone': extra['phone'] ?? extra['contact:phone'],
      'website': extra['website'] ?? extra['contact:website'],
      'only': extra['diet:halal'] == 'only',
    });
  }
  return _nearestFoods(out, lat, lon).take(8).toList();
}

/// One place a city search can mean ("Milton, Ontario" vs "Milton, Mass.").
class PlaceChoice {
  final String label;
  final double lat, lon;
  const PlaceChoice(this.label, this.lat, this.lon);

  /// "Milton" from "Milton, Halton Region, Ontario, Canada".
  String get shortName => label.split(',').first.trim();

  /// "Canada" from the same label; empty when the label has one part.
  String get country {
    final List<String> parts = label.split(',');
    return parts.length > 1 ? parts.last.trim() : '';
  }
}

/// Looks [query] up in OpenStreetMap's place search and returns the distinct
/// places it names. Throws on a network or format failure so the caller can
/// say so.
Future<List<PlaceChoice>> searchPlaces(
  http.Client client,
  String query, {
  double? nearLat,
  double? nearLon,
  Duration timeout = const Duration(seconds: 10),
}) async {
  final http.Response res = await client
      .get(Uri.parse('https://nominatim.openstreetmap.org/search?q='
          '${Uri.encodeComponent(query.trim())}&format=json&limit=8'))
      .timeout(timeout);
  if (res.statusCode != 200) {
    throw const MapSearchFailure('place lookup failed');
  }
  return placeChoicesFrom(json.decode(res.body) as List<dynamic>,
      nearLat: nearLat, nearLon: nearLon);
}

/// Turns a Nominatim answer into the distinct places it names. Entries that
/// sit within [minSeparationMeters] of one already kept are the same town and
/// are dropped. When a saved place is known ([nearLat], [nearLon]) the
/// closest comes first; otherwise the geocoder's own order is kept. Never
/// more than five.
List<PlaceChoice> placeChoicesFrom(
  List<dynamic> raw, {
  double? nearLat,
  double? nearLon,
  double minSeparationMeters = 15000,
}) {
  final List<PlaceChoice> all = <PlaceChoice>[];
  for (final dynamic e in raw) {
    if (e is! Map) continue;
    final double? la = double.tryParse('${e['lat']}');
    final double? lo = double.tryParse('${e['lon']}');
    if (la == null || lo == null) continue;
    final dynamic name = e['display_name'];
    all.add(PlaceChoice(name is String && name.isNotEmpty ? name : 'Unnamed place', la, lo));
  }
  if (nearLat != null && nearLon != null) {
    all.sort((PlaceChoice a, PlaceChoice b) =>
        masjidDistanceMeters(nearLat, nearLon, a.lat, a.lon)
            .compareTo(masjidDistanceMeters(nearLat, nearLon, b.lat, b.lon)));
  }
  final List<PlaceChoice> kept = <PlaceChoice>[];
  for (final PlaceChoice c in all) {
    final bool dup = kept.any((PlaceChoice k) =>
        masjidDistanceMeters(k.lat, k.lon, c.lat, c.lon) < minSeparationMeters);
    if (!dup) kept.add(c);
    if (kept.length == 5) break;
  }
  return kept;
}
