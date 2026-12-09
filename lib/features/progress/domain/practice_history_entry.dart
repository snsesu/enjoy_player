/// One row of practice history, from any practice surface.
library;

/// Which surface produced a history row (ordinal matches the SQL `kind`).
enum PracticeHistoryKind { recording, dictation, vocabularyReview }

/// A single practice record ready to render (already flattened by the query,
/// so the list does not need three different row types).
class PracticeHistoryEntry {
  const PracticeHistoryEntry({
    required this.id,
    required this.kind,
    required this.at,
    required this.value,
    required this.label,
  });

  final String id;
  final PracticeHistoryKind kind;
  final DateTime at;

  /// Milliseconds for [PracticeHistoryKind.recording], accuracy percent for
  /// [PracticeHistoryKind.dictation], 0 for reviews.
  final int value;

  /// The practised text (reference line or vocabulary word), possibly empty.
  final String label;

  /// A dictation that was not perfect — the mistakes review's filter.
  bool get isMistake =>
      kind == PracticeHistoryKind.dictation && value < 100;
}
