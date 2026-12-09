/// Practice history rows shared by the Progress board and the mistakes review.
///
/// Both surfaces list the same [PracticeHistoryEntry] values, so the row
/// rendering (icon, label, relative day, value badge) lives in one place.
library;

import 'package:material_ui/material_ui.dart';

import 'package:enjoy_player/core/format/cached_number_format.dart';
import 'package:enjoy_player/core/format/practice_duration.dart';
import 'package:enjoy_player/core/presentation/relative_day_label.dart';
import 'package:enjoy_player/core/theme/enjoy_icons.dart';
import 'package:enjoy_player/core/theme/widgets/enjoy_card.dart';
import 'package:enjoy_player/core/theme/widgets/enjoy_icon_tile.dart';
import 'package:enjoy_player/features/progress/domain/practice_history_entry.dart';
import 'package:enjoy_player/features/settings/presentation/widgets/settings_row.dart';
import 'package:enjoy_player/l10n/app_localizations.dart';

/// Localized name of a history row's surface.
String practiceHistoryKindLabel(
  AppLocalizations l10n,
  PracticeHistoryKind kind,
) => switch (kind) {
  PracticeHistoryKind.recording => l10n.progressHistoryRecording,
  PracticeHistoryKind.dictation => l10n.progressHistoryDictation,
  PracticeHistoryKind.vocabularyReview => l10n.progressHistoryReview,
};

IconData practiceHistoryKindIcon(PracticeHistoryKind kind) => switch (kind) {
  PracticeHistoryKind.recording => EnjoyIcons.mic,
  PracticeHistoryKind.dictation => EnjoyIcons.subtitles,
  PracticeHistoryKind.vocabularyReview => EnjoyIcons.vocabulary,
};

/// Rows for [entries], newest first, inside a single card.
class PracticeHistoryList extends StatelessWidget {
  const PracticeHistoryList({super.key, required this.entries});

  final List<PracticeHistoryEntry> entries;

  @override
  Widget build(BuildContext context) {
    return EnjoyCard(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0) const SettingsRowDivider(),
            _PracticeHistoryRow(entry: entries[i]),
          ],
        ],
      ),
    );
  }
}

class _PracticeHistoryRow extends StatelessWidget {
  const _PracticeHistoryRow({required this.entry});

  final PracticeHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final kindLabel = practiceHistoryKindLabel(l10n, entry.kind);
    final day = relativeDayLabel(l10n, locale, entry.at);
    return SettingsRow(
      title: entry.label.trim().isEmpty ? kindLabel : entry.label.trim(),
      subtitle: entry.label.trim().isEmpty ? day : '$kindLabel · $day',
      leadingIcon: practiceHistoryKindIcon(entry.kind),
      leadingIconTone: entry.isMistake
          ? EnjoyIconTileTone.brand
          : EnjoyIconTileTone.neutral,
      valueBadge: _badge(context, l10n),
      showChevron: false,
    );
  }

  Widget? _badge(BuildContext context, AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final number = cachedDecimalPattern(locale);
    switch (entry.kind) {
      case PracticeHistoryKind.dictation:
        return SettingsValuePill(label: '${number.format(entry.value)}%');
      case PracticeHistoryKind.recording:
        return SettingsValuePill(
          label: formatPracticeDuration(l10n, entry.value),
        );
      case PracticeHistoryKind.vocabularyReview:
        return null;
    }
  }
}
