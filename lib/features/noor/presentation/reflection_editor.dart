import 'package:flutter/material.dart' hide Text;

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../../app/theme/widgets/named_sheet.dart';
import '../../../app/theme/widgets/tr_text.dart';

/// Starters that remove the blank page. Tapping one puts it at the start of
/// the box so the person can finish the sentence.
const List<String> kReflectionStarters = <String>[
  'What stood out to me was…',
  'One thing I will do today is…',
  'I am grateful for…',
  'Something I want to understand better is…',
];

/// Opens the writing sheet and returns the text, or null if closed.
/// [about] names what is being reflected on (shown above the box);
/// [prompt] is the question the box asks; [initial] pre-fills for editing.
Future<String?> showReflectionEditor(
  BuildContext context, {
  String? about,
  String? prompt,
  String initial = '',
  bool editing = false,
}) {
  final TextEditingController controller = TextEditingController(text: initial);
  final FocusNode focus = FocusNode();
  final ValueNotifier<String?> hint = ValueNotifier<String?>(null);
  return showNamedSheet<String>(
    label: editing ? 'Edit your reflection' : 'Your reflection',
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext sheetContext) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
        ),
        child: GlassCard(
          strong: true,
          borderRadius: 24,
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        editing ? 'Edit reflection' : 'Your Reflection',
                        style: AppText.titleMedium,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      icon: Icon(
                        Icons.close,
                        size: 20,
                        color: AppColors.sand.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
                if (about != null) ...<Widget>[
                  Text(
                    'About: $about',
                    key: const Key('reflection-about'),
                    style: AppText.bodyMuted.copyWith(fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                ],
                ValueListenableBuilder<String?>(
                  valueListenable: hint,
                  builder: (BuildContext _, String? h, Widget? _) => TextField(
                    key: const Key('reflection-field'),
                    controller: controller,
                    focusNode: focus,
                    autofocus: true,
                    minLines: 4,
                    maxLines: 8,
                    maxLength: 1000,
                    textCapitalization: TextCapitalization.sentences,
                    style: AppText.body,
                    onChanged: (_) => hint.value = null,
                    decoration: InputDecoration(
                      errorText: h,
                      hintText: prompt ?? 'Write a few words from your heart',
                      hintStyle: AppText.bodyMuted.copyWith(
                        color: AppColors.textFaint,
                      ),
                      filled: true,
                      fillColor: AppColors.night.withValues(alpha: 0.5),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.gold.withValues(alpha: 0.2),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.gold.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),
                ),
                if (!editing) ...<Widget>[
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: <Widget>[
                      for (final String s in kReflectionStarters)
                        ActionChip(
                          key: Key('starter-${kReflectionStarters.indexOf(s)}'),
                          label: Text(s, style: const TextStyle(fontSize: 12)),
                          onPressed: () {
                            final String cur = controller.text;
                            controller.text = cur.isEmpty ? '$s ' : '$cur\n$s ';
                            controller.selection = TextSelection.collapsed(
                              offset: controller.text.length,
                            );
                            // Back into the box so the person can keep typing.
                            focus.requestFocus();
                          },
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                GoldButton(
                  label: editing ? 'Save changes' : 'Save Reflection',
                  onPressed: () {
                    final String text = controller.text.trim();
                    if (text.isEmpty) {
                      hint.value = 'Write a few words first';
                      return;
                    }
                    Navigator.of(sheetContext).pop(text);
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
