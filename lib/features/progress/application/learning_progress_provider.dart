/// Local, offline learning-progress stream for the Progress board.
///
/// The board is derived from what the learner actually did on this device, so
/// it reads the three tables the app writes practice into. There is no server
/// call here: `GET /api/v1/mine/stats` remains the Home goal card's source and
/// this stream deliberately does not duplicate it.
library;

import 'package:drift/drift.dart' show ResultSetImplementation;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:enjoy_player/data/db/app_database.dart';
import 'package:enjoy_player/data/db/app_database_provider.dart';
import 'package:enjoy_player/features/auth/application/auth_controller.dart';
import 'package:enjoy_player/features/progress/domain/learning_progress.dart';

/// Every practice row on the device, as `(ts, kind, value)`.
///
/// `recordings.created_at` and `dictations.created_at` are Drift `dateTime`
/// columns (unix seconds); `vocabulary_reviews.at` is the same. Casting to
/// INTEGER keeps the union stable if a synced row ever lands as text. The
/// `kind` ordinal matches [PracticeActivityKind] order.
const String _kActivitySql = '''
SELECT CAST(r.created_at AS INTEGER) AS ts, 0 AS kind,
       CAST(r.duration AS INTEGER) AS value
  FROM recordings AS r
UNION ALL
SELECT CAST(d.created_at AS INTEGER) AS ts, 1 AS kind,
       CAST(d.accuracy AS INTEGER) AS value
  FROM dictations AS d
UNION ALL
SELECT CAST(v.at AS INTEGER) AS ts, 2 AS kind, 0 AS value
  FROM vocabulary_reviews AS v
''';

/// Charts, streak, and totals over the learner's real practice.
///
/// Signed out, the app has no user database ([appDatabaseProvider] throws by
/// design), so the board reports the empty snapshot instead of crashing — the
/// screen renders the sign-in prompt from the auth state.
final learningProgressProvider =
    StreamProvider<LearningProgressSnapshot>((ref) {
      final signedIn = ref.watch(authIsSignedInProvider);
      if (!signedIn) {
        return Stream<LearningProgressSnapshot>.value(
          LearningProgressSnapshot.empty(now: DateTime.now()),
        );
      }

      final db = ref.watch(appDatabaseProvider);
      return db
          .customSelect(
            _kActivitySql,
            // Explicit element type: a mixed literal of three different
            // table classes otherwise infers `Object` and fails to match
            // drift's `Set<ResultSetImplementation>` parameter.
            readsFrom: <ResultSetImplementation>{
              db.recordings,
              db.dictations,
              db.vocabularyReviews,
            },
          )
          .watch()
          .map(
            (rows) => buildLearningProgress(
              events: [
                for (final row in rows)
                  PracticeActivityEvent(
                    at: DateTime.fromMillisecondsSinceEpoch(
                      row.read<int>('ts') * 1000,
                    ),
                    kind: PracticeActivityKind.values[row.read<int>('kind')],
                    value: row.read<int>('value'),
                  ),
              ],
              now: DateTime.now(),
            ),
          );
    });
