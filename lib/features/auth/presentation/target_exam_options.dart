import 'package:nebula_quiz_ai/core/config/study_goal.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Backend-style slugs aligned with `users.target_exam` in developer doc.
const List<String> kTargetExamCodes = <String>['neet', 'jee', 'ssc', 'upsc', 'placement', 'general'];

String targetExamLabel(AppLocalizations l10n, String code, [List<StudyGoal>? dynamicGoals]) {
  switch (code) {
    case 'jee':
      return l10n.examJee;
    case 'ssc':
      return l10n.examSsc;
    case 'upsc':
      return l10n.examUpsc;
    case 'placement':
      return l10n.examPlacement;
    case 'general':
      return l10n.examGeneral;
    case 'neet':
      return l10n.examNeet;
    default:
      if (dynamicGoals != null && dynamicGoals.isNotEmpty) {
        for (final StudyGoal goal in dynamicGoals) {
          if (goal.slug == code) {
            if (l10n.localeName == 'hi') {
              return goal.nameHindi ?? goal.name;
            }
            return goal.name;
          }
        }
      }
      return code;
  }
}
