/// Save-letter-sounds row for the School of Letters: one tap keeps every
/// letter's example recitation on this device. (The old standalone letters
/// grid screen was unreachable and has been removed; the live School of
/// Letters is in wasia_lessons.dart.)
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/theme/widgets/tr_text.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../application/letter_audio_provider.dart';
import '../domain/recitation_audio.dart';
import '../../downloads/application/audio_store_provider.dart';
import '../../downloads/data/audio_file_store.dart';
import '../../downloads/domain/download_catalog.dart';

/// One tap to keep every letter's example recitation on this device, so
/// "Hear it" works with no internet. Nothing downloads on its own: it asks
/// first, shows progress, and can be cancelled.
class SaveLetterSoundsRow extends ConsumerStatefulWidget {
  const SaveLetterSoundsRow({super.key});

  @override
  ConsumerState<SaveLetterSoundsRow> createState() =>
      _SaveLetterSoundsRowState();
}

class _SaveLetterSoundsRowState extends ConsumerState<SaveLetterSoundsRow> {
  bool _running = false;
  bool _cancel = false;
  int _done = 0;
  int _total = letterSoundRefs().length;
  String? _message;

  Future<void> _start() async {
    if (_running) return;
    final int count = letterSoundRefs().length;
    final String size = formatBytes(
      estimateAudioBytes(ReciterPack.alHusary, count),
    );
    final bool? go = await showDialog<bool>(
      context: context,
      builder: (BuildContext c) => AlertDialog(
        title: const Text('Save letter sounds?'),
        content: Text(
          'This downloads $count short recitations, about $size in all. '
          'It uses your Wi-Fi or mobile data, so Wi-Fi is best if your data '
          'is limited. They stay on this device, and the letter sounds then '
          'play with no internet.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(c).pop(false),
            child: const Text('Not now'),
          ),
          FilledButton(
            key: const Key('letter-sounds-confirm'),
            onPressed: () => Navigator.of(c).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (go != true || !mounted) return;
    final AudioFileStore store = ref.read(audioFileStoreProvider);
    setState(() {
      _running = true;
      _cancel = false;
      _message = null;
      _done = 0;
      _total = count;
    });
    final LetterSoundsResult r = await saveLetterSounds(
      store: store,
      cancelled: () => _cancel,
      onProgress: (int done, int total) {
        if (mounted) {
          setState(() {
            _done = done;
            _total = total;
          });
        }
      },
    );
    if (!mounted) return;
    setState(() {
      _running = false;
      _message = r.cancelled
          ? 'Stopped. ${r.saved} of ${r.total} letter sounds are saved.'
          : r.stoppedBecause != null
          ? '${r.stoppedBecause} (${r.saved} of ${r.total} saved.)'
          : 'All ${r.total} letter sounds are saved on this device.';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_running) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          LinearProgressIndicator(
            key: const Key('letter-sounds-progress'),
            value: _total == 0 ? null : _done / _total,
          ),
          const SizedBox(height: 6),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Saving letter sounds: $_done of $_total',
                  style: AppText.caption,
                ),
              ),
              TextButton(
                key: const Key('letter-sounds-cancel'),
                onPressed: () => setState(() => _cancel = true),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        OutlinedButton.icon(
          key: const Key('letter-sounds-save'),
          onPressed: _start,
          icon: const Icon(Icons.download_outlined, size: 20),
          label: const Text('Save letter sounds for offline'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(48, 48),
            foregroundColor: AppColors.gold,
            side: BorderSide(color: AppColors.gold.withValues(alpha: 0.5)),
          ),
        ),
        if (_message != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              _message!,
              key: const Key('letter-sounds-message'),
              style: AppText.caption,
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}
