/// Mistakes review: dictation attempts that were not fully correct.
///
/// This is a filter over the same practice history the Progress board shows,
/// so the list is always the learner's real activity — nothing is generated
/// and no attempt is hidden.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:enjoy_player/core/layout/enjoy_page_kind.dart';
import 'package:enjoy_player/core/theme/widgets/empty_state.dart';
import 'package:enjoy_player/core/theme/widgets/enjoy_page.dart';
import 'package:enjoy_player/core/theme/widgets/error_state.dart';
import 'package:enjoy_player/features/auth/application/auth_controller.dart';
import 'package:enjoy_player/features/progress/application/practice_history_provider.dart';
import 'package:enjoy_player/features/progress/presentation/widgets/practice_history_rows.dart';
import 'package:enjoy_player/l10n/app_localizations.dart';

class MistakesScreen extends ConsumerWidget {
  const MistakesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final signedIn = ref.watch(authIsSignedInProvider);

    return EnjoyPage(
      kind: EnjoyPageKind.hub,
      showBack: true,
      title: l10n.progressMistakesTitle,
      body: (context, metrics) {
        if (!signedIn) {
          return EmptyState(
            title: l10n.authSignInTitle,
            subtitle: l10n.authSignInSubtitle,
            action: () => context.go('/sign-in'),
            actionLabel: l10n.authSignInCta,
          );
        }
        final historyAsync = ref.watch(practiceHistoryProvider);
        return historyAsync.when(
          skipLoadingOnReload: true,
          data: (entries) {
            final mistakes = [
              for (final entry in entries)
                if (entry.isMistake) entry,
            ];
            if (mistakes.isEmpty) {
              return EmptyState(
                title: l10n.progressMistakesEmptyTitle,
                subtitle: l10n.progressMistakesEmptyHint,
              );
            }
            return ListView(
              padding: metrics.padding(top: 20, bottom: 40),
              children: [
                Text(
                  l10n.progressMistakesHint,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                PracticeHistoryList(entries: mistakes),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => ErrorState(
            message: '${l10n.error}: $error',
            onRetry: () => ref.invalidate(practiceHistoryProvider),
          ),
        );
      },
    );
  }
}
