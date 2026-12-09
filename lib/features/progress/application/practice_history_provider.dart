/// Recent practice history (and the mistakes derived from it).
///
/// One query flattens the three practice tables into a single newest-first
/// list: pronunciation takes carry their transcript line, dictations carry
/// theirs plus the accuracy, and vocabulary reviews carry the word they were
/// reviewing. Both the history section and the mistakes review read this
/// stream, so the two views can never disagree.
library;

import 'package:drift/drift.dart' show ResultSetImplementation;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:enjoy_player/data/db/app_database.dart';
import 'package:enjoy_player/data/db/app_database_provider.dart';
import 'package:enjoy_player/features/auth/application/auth_controller.dart';
import 'package:enjoy_player/features/progress/domain/practice_history_entry.dart';

/// Newest practice rows across recordings, dictations, and reviews.
const String _kHistorySql = '''
SELECT r.id AS id, 0 AS kind, CAST(r.created_at AS INTEGER) AS ts,
       CAST(r.duration AS INTEGER) AS value, r.reference_text AS label
  FROM recordings AS r
UNION ALL
SELECT d.id, 1, CAST(d.created_at AS INTEGER),
       CAST(d.accuracy AS INTEGER), d.reference_text
  FROM dictations AS d
UNION ALL
SELECT v.id, 2, CAST(v.at AS INTEGER), 0, COALESCE(vi.word, '')
  FROM vocabulary_reviews AS v
  LEFT JOIN vocabulary_items AS vi ON vi.id = v.vocabulary_item_id
ORDER BY ts DESC
LIMIT 200
''';

/// Newest-first practice history used by the Progress board.
final practiceHistoryProvider =
    StreamProvider<List<PracticeHistoryEntry>>((ref) {
      final signedIn = ref.watch(authIsSignedInProvider);
      if (!signedIn) {
        return Stream<List<PracticeHistoryEntry>>.value(
          const <PracticeHistoryEntry>[],
        );
      }

      final db = ref.watch(appDatabaseProvider);
      return db
          .customSelect(
            _kHistorySql,
            readsFrom: <ResultSetImplementation>{
              db.recordings,
              db.dictations,
              db.vocabularyReviews,
              db.vocabularyItems,
            },
          )
          .watch()
          .map(
            (rows) => [
              for (final row in rows)
                PracticeHistoryEntry(
                  id: row.read<String>('id'),
                  kind: PracticeHistoryKind.values[row.read<int>('kind')],
                  at: DateTime.fromMillisecondsSinceEpoch(
                    row.read<int>('ts') * 1000,
                  ),
                  value: row.read<int>('value'),
                  label: row.read<String?>('label') ?? '',
                ),
            ],
          );
    });
