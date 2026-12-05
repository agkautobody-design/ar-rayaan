/// "How strong is the evidence?": the five labels, what each one means, and
/// what a label is not.
library;

import 'package:flutter/material.dart' hide Text;

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../domain/bms_models.dart';
import 'bms_widgets.dart';

Future<void> showBmsEvidenceSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.navy,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (BuildContext sheet) => const BmsEvidenceSheet(),
  );
}

class BmsEvidenceSheet extends StatelessWidget {
  const BmsEvidenceSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          children: <Widget>[
            Semantics(
              header: true,
              child: Text('How strong is the evidence?',
                  style: AppText.displayMedium.copyWith(fontSize: 22)),
            ),
            const SizedBox(height: 8),
            Text(
              'Every finding in this module has one of five labels. The label '
              'describes the research. It does not say whether you should do '
              'something.',
              style: AppText.body.copyWith(height: 1.5),
            ),
            const SizedBox(height: 16),
            for (final BmsEvidence e in BmsEvidence.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    BmsEvidenceChip(e),
                    const SizedBox(height: 6),
                    Text(e.meaning, style: AppText.body.copyWith(height: 1.5)),
                  ],
                ),
              ),
            Text(
              'A label is not a promise. Research can be wrong or change, and '
              'a result in a group may not apply to you.',
              style: AppText.bodyMuted.copyWith(fontSize: 14, height: 1.5),
            ),
            const BmsNotAdvice(),
            const SizedBox(height: 8),
            GoldButton(
              label: 'Close',
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ],
        ),
      ),
    );
  }
}
