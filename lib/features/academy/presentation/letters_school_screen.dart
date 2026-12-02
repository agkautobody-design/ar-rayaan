/// Letters school — the 28-letter grid and the letter lesson sheet.
/// Locked visual rhythm: centered gold icon (the letter), Playfair
/// title, muted line beneath. Mastery ring appears after all four
/// forms are traced + audio heard (engine lands with the tracing
/// canvas; the grid and lesson ship now).
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/theme/widgets/tr_text.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../application/letter_audio_provider.dart';
import '../domain/recitation_audio.dart';
import '../../downloads/application/audio_store_provider.dart';
import '../../downloads/data/audio_file_store.dart';
import '../../downloads/domain/download_catalog.dart';
import '../domain/letters_data.dart';
import '../../../app/theme/widgets/named_sheet.dart';
import '../../reading/presentation/arabic_block.dart';

class LettersSchoolScreen extends StatelessWidget {
  const LettersSchoolScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: Column(
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
                child: SaveLetterSoundsRow(),
              ),
              Expanded(child: _grid()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _grid() {
    return GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemCount: kHijaiLetters.length,
            itemBuilder: (context, i) {
              final LetterEntry l = kHijaiLetters[i];
              return GlassCard(
                onTap: () => showNamedSheet<void>(
                  label: 'Letter',
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => _LetterSheet(letter: l),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      l.isolated,
                      style: const TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 30,
                        color: AppColors.gold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(l.name, style: AppText.caption,
                        textAlign: TextAlign.center),
                  ],
                ),
              );
            },
    );
  }
}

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

class _LetterSheet extends StatelessWidget {
  const _LetterSheet({required this.letter});

  final LetterEntry letter;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      maxChildSize: 0.9,
      minChildSize: 0.4,
      builder: (context, controller) => Container(
        decoration: const BoxDecoration(
          color: const Color(0xFF0B1426), // deep navy sheet surface
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          border: Border(top: BorderSide(color: AppColors.gold)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: ListView(
          controller: controller,
          children: <Widget>[
            Center(
              child: Text(
                letter.isolated,
                style: const TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 96,
                  color: AppColors.gold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(letter.name,
                style: AppText.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Where it comes from',
                      style: AppText.caption.copyWith(color: AppColors.gold)),
                  const SizedBox(height: 6),
                  Text(letter.makhraj, style: AppText.body),
                ],
              ),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: () => _LetterAudio.playExample(letter),
              icon: const Icon(Icons.volume_up_outlined, size: 20),
              label: const Text('Hear it in the Qur’an'),
            ),
            const SizedBox(height: 10),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('In the Qur’an',
                      style: AppText.caption.copyWith(color: AppColors.gold)),
                  const SizedBox(height: 6),
                  ArabicBlock(arabic: letter.example, arabicSize: 28),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _LetterAudio {
  _LetterAudio._();
  static Future<void> playExample(LetterEntry letter) =>
      LetterAudioProvider.instance.play(letter);
}
