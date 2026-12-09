/// Progress board: streak, practice volume, daily activity, dictation accuracy.
///
/// Every figure is an aggregate of rows the learner already produced on this
/// device (recordings, dictations, vocabulary reviews). A learner with no
/// activity sees an explicit empty state instead of zeroed charts.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:enjoy_player/core/format/cached_date_format.dart';
import 'package:enjoy_player/core/format/cached_number_format.dart';
import 'package:enjoy_player/core/layout/enjoy_page_kind.dart';
import 'package:enjoy_player/core/theme/enjoy_icons.dart';
import 'package:enjoy_player/core/theme/enjoy_tokens.dart';
import 'package:enjoy_player/core/theme/typography.dart';
import 'package:enjoy_player/core/theme/widgets/editorial_header.dart';
import 'package:enjoy_player/core/theme/widgets/enjoy_button.dart';
import 'package:enjoy_player/core/theme/widgets/empty_state.dart';
import 'package:enjoy_player/core/theme/widgets/enjoy_card.dart';
import 'package:enjoy_player/core/theme/widgets/enjoy_icon_tile.dart';
import 'package:enjoy_player/core/theme/widgets/enjoy_page.dart';
import 'package:enjoy_player/core/theme/widgets/error_state.dart';
import 'package:enjoy_player/features/auth/application/auth_controller.dart';
import 'package:enjoy_player/features/library/presentation/todays_goal_card.dart';
import 'package:enjoy_player/features/progress/application/practice_history_provider.dart';
import 'package:enjoy_player/features/progress/domain/practice_history_entry.dart';
import 'package:enjoy_player/features/progress/application/learning_progress_provider.dart';
import 'package:enjoy_player/features/progress/domain/learning_progress.dart';
import 'package:enjoy_player/features/progress/presentation/widgets/practice_history_rows.dart';
import 'package:enjoy_player/features/progress/presentation/widgets/progress_activity_chart.dart';
import 'package:enjoy_player/l10n/app_localizations.dart';

/// Two side-by-side hero cards need this much pane width.
const double _kHeroSplitMinWidth = 720;

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final signedIn = ref.watch(authIsSignedInProvider);

    return EnjoyPage(
      kind: EnjoyPageKind.hub,
      showBack: true,
      title: l10n.progressTitle,
      body: (context, metrics) {
        if (!signedIn) {
          return EmptyState(
            title: l10n.authSignInTitle,
            subtitle: l10n.authSignInSubtitle,
            action: () => context.go('/sign-in'),
            actionLabel: l10n.authSignInCta,
          );
        }

        final progressAsync = ref.watch(learningProgressProvider);
        return progressAsync.when(
          skipLoadingOnReload: true,
          data: (snapshot) {
            if (snapshot.isEmpty) {
              return EmptyState(
                title: l10n.progressEmptyTitle,
                subtitle: l10n.progressEmptyHint,
                action: () => context.go('/library'),
                actionLabel: l10n.progressEmptyAction,
              );
            }
            return SingleChildScrollView(
              padding: metrics.padding(top: 24, bottom: 48),
              child: _ProgressBody(snapshot: snapshot),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => ErrorState(
            message: '${l10n.error}: $error',
            onRetry: () => ref.invalidate(learningProgressProvider),
          ),
        );
      },
    );
  }
}

class _ProgressBody extends StatelessWidget {
  const _ProgressBody({required this.snapshot});

  final LearningProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final t = EnjoyThemeTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The daily goal already exists (profile goal + Home card) and its
        // provider is the server's own stats call — reuse it here rather than
        // deriving a second, disagreeing number.
        const TodaysGoalCard(),
        SizedBox(height: t.space20),
        _HeroRow(snapshot: snapshot),
        SizedBox(height: t.space20),
        _ActivityCard(snapshot: snapshot),
        SizedBox(height: t.space20),
        _TotalsRow(snapshot: snapshot),
        SizedBox(height: t.space20),
        _AccuracyCard(snapshot: snapshot),
        SizedBox(height: t.space20),
        const _HistorySection(),
      ],
    );
  }
}

/// Newest practice rows plus the entry point to the mistakes review.
class _HistorySection extends ConsumerWidget {
  const _HistorySection();

  /// How many rows the board shows before the learner opens the full review.
  static const int _previewCount = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final t = EnjoyThemeTokens.of(context);
    final all =
        ref.watch(practiceHistoryProvider).valueOrNull ??
        const <PracticeHistoryEntry>[];
    if (all.isEmpty) return const SizedBox.shrink();
    final entries = all.take(_previewCount).toList(growable: false);
    final hasMistakes = all.any((entry) => entry.isMistake);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EnjoySectionHeader(
          title: l10n.progressHistoryTitle,
          trailing: hasMistakes
              ? EnjoyButton.ghost(
                  size: EnjoyButtonSize.small,
                  onPressed: () => context.push('/progress/mistakes'),
                  child: Text(l10n.progressMistakesAction),
                )
              : null,
        ),
        SizedBox(height: t.space12),
        PracticeHistoryList(entries: entries),
      ],
    );
  }
}

class _HeroRow extends StatelessWidget {
  const _HeroRow({required this.snapshot});

  final LearningProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final streak = _StreakCard(snapshot: snapshot);
    final time = _PracticeTimeCard(snapshot: snapshot);
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < _kHeroSplitMinWidth) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [streak, const SizedBox(height: 16), time],
          );
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: streak),
              const SizedBox(width: 20),
              Expanded(child: time),
            ],
          ),
        );
      },
    );
  }
}

/// Locale-formatted integer (Persian digits under `fa`).
String _count(BuildContext context, int value) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return cachedDecimalPattern(locale).format(value);
}

String _percent(BuildContext context, double value) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return '${cachedDecimalPattern(locale).format(value.round())}%';
}

/// Localized practice duration (`2h 5m` → `۲ ساعت و ۵ دقیقه`).
String _duration(AppLocalizations l10n, int milliseconds) {
  final seconds = milliseconds ~/ 1000;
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

class _StreakCard extends StatelessWidget {
  const _StreakCard({required this.snapshot});

  final LearningProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = EnjoyThemeTokens.of(context);
    final tt = Theme.of(context).textTheme;
    return EnjoyCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
        child: Row(
          children: [
            EnjoyIconTile(
              icon: EnjoyIcons.flame,
              tone: EnjoyIconTileTone.brand,
              size: 56,
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _count(context, snapshot.streakDays),
                    style: enjoyDisplayStyle(
                      context,
                      size: 40,
                      color: t.ink,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.progressStreakLabel,
                    style: tt.bodyMedium?.copyWith(
                      fontSize: 14,
                      color: t.ink2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.progressBestStreak(
                      _count(context, snapshot.longestStreakDays),
                    ),
                    style: tt.bodySmall?.copyWith(fontSize: 12, color: t.ink3),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PracticeTimeCard extends StatelessWidget {
  const _PracticeTimeCard({required this.snapshot});

  final LearningProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = EnjoyThemeTokens.of(context);
    final tt = Theme.of(context).textTheme;
    return EnjoyCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
        child: Row(
          children: [
            EnjoyIconTile(
              icon: EnjoyIcons.waveform,
              tone: EnjoyIconTileTone.neutral,
              size: 56,
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _duration(l10n, snapshot.totalRecordingDurationMs),
                    style: enjoyDisplayStyle(
                      context,
                      size: 24,
                      color: t.ink,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.progressPracticeTime,
                    style: tt.bodyMedium?.copyWith(
                      fontSize: 14,
                      color: t.ink2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${l10n.progressActiveDays} · '
                    '${_count(context, snapshot.activeDayCount)}',
                    style: tt.bodySmall?.copyWith(fontSize: 12, color: t.ink3),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.snapshot});

  final LearningProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = EnjoyThemeTokens.of(context);
    final tt = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final first = snapshot.days.isEmpty ? null : snapshot.days.first.day;
    final last = snapshot.days.isEmpty ? null : snapshot.days.last.day;
    final range = first == null || last == null
        ? ''
        : '${cachedDateFormat('MMMd', locale).format(first)} – '
              '${cachedDateFormat('MMMd', locale).format(last)}';
    return EnjoyCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EnjoySectionHeader(
              title: l10n.progressLast30Days,
              caption: range.isEmpty ? null : range,
            ),
            const SizedBox(height: 18),
            ProgressActivityChart(
              days: snapshot.days,
              maxCount: snapshot.maxDayActivityCount,
              semanticsLabel:
                  '${l10n.progressLast30Days}, '
                  '${l10n.progressActiveDays}: '
                  '${_count(context, snapshot.activeDayCount)}',
            ),
            const SizedBox(height: 10),
            Text(
              l10n.progressToday,
              style: tt.bodySmall?.copyWith(fontSize: 12, color: t.ink3),
              // The painter always draws the newest day at the physical right,
              // so the caption stays physically right in RTL too.
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ),
    );
  }
}

class _TotalsRow extends StatelessWidget {
  const _TotalsRow({required this.snapshot});

  final LearningProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = EnjoyThemeTokens.of(context);
    // IntrinsicHeight gives the stretch alignment a bounded cross axis; without
    // it the row would ask its tiles for infinite height inside the scroll view.
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _StatTile(
              icon: EnjoyIcons.mic,
              label: l10n.progressRecordingsLabel,
              value: _count(context, snapshot.totalRecordings),
            ),
          ),
          SizedBox(width: t.space12),
          Expanded(
            child: _StatTile(
              icon: EnjoyIcons.subtitles,
              label: l10n.progressDictationsLabel,
              value: _count(context, snapshot.totalDictations),
            ),
          ),
          SizedBox(width: t.space12),
          Expanded(
            child: _StatTile(
              icon: EnjoyIcons.vocabulary,
              label: l10n.progressWordsReviewedLabel,
              value: _count(context, snapshot.totalVocabularyReviews),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final t = EnjoyThemeTokens.of(context);
    final tt = Theme.of(context).textTheme;
    return EnjoyCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            EnjoyIconTile(icon: icon, size: 28),
            const SizedBox(height: 12),
            Text(
              value,
              style: enjoyDisplayStyle(context, size: 24, color: t.ink),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: tt.bodySmall?.copyWith(fontSize: 12, color: t.ink3),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccuracyCard extends StatelessWidget {
  const _AccuracyCard({required this.snapshot});

  final LearningProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = EnjoyThemeTokens.of(context);
    final tt = Theme.of(context).textTheme;
    final accuracy = snapshot.averageDictationAccuracy;
    return EnjoyCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
        child: Row(
          children: [
            EnjoyIconTile(
              icon: EnjoyIcons.target,
              tone: EnjoyIconTileTone.brand,
              size: 48,
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.progressAccuracyTitle,
                    style: tt.bodyMedium?.copyWith(
                      fontSize: 14,
                      color: t.ink2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    accuracy == null
                        ? l10n.progressAccuracyEmpty
                        : _percent(context, accuracy),
                    style: accuracy == null
                        ? tt.bodySmall?.copyWith(
                            fontSize: 12,
                            color: t.ink3,
                          )
                        : enjoyDisplayStyle(
                            context,
                            size: 26,
                            color: t.ink,
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
