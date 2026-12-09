/// Localized practice-duration phrasing shared by the progress board, the
/// recent-activity rows, and the mistakes review.
library;

import 'package:enjoy_player/l10n/app_localizations.dart';

/// Formats a duration in milliseconds as the largest sensible unit pair:
/// `2h 5m` → `۲ ساعت و ۵ دقیقه`, `1m 30s` → `۱ دقیقه و ۳۰ ثانیه`,
/// `45s` → `۴۵ ثانیه`.
///
/// The unit strings live in the app's ARB files, so the wording follows the
/// interface language while the digits are formatted by the caller-visible
/// locale inside the generated message.
String formatPracticeDuration(AppLocalizations l10n, int milliseconds) {
  final safe = milliseconds < 0 ? 0 : milliseconds;
  final seconds = safe ~/ 1000;
  final minutes = seconds ~/ 60;
  final hours = minutes ~/ 60;
  if (hours > 0) {
    return l10n.progressDurationHoursMinutes(hours, minutes % 60);
  }
  if (minutes > 0) {
    return l10n.progressDurationMinutesSeconds(minutes, seconds % 60);
  }
  return l10n.progressDurationSeconds(seconds);
}
