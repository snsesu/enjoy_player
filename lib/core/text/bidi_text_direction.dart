/// Per-string writing direction for mixed-direction UI.
///
/// The app's interface can be Persian (RTL) while the *content* it teaches —
/// transcript lines, subtitle cues, example sentences, vocabulary entries — is
/// English or another LTR language. Ambient [Directionality] is the interface
/// language, so content strings must opt out of it explicitly; otherwise an
/// English sentence in the Persian UI renders with its punctuation and opening
/// bracket mirrored.
///
/// This is deliberately a **heuristic**, not a full Unicode Bidi
/// implementation: it answers "which direction does this string start in",
/// which is all [TextDirection] needs. The first *strong* character decides:
///
/// - Arabic-script letters (U+0600–U+06FF plus the supplement and presentation
///   blocks) and Hebrew letters → RTL;
/// - Latin, Greek, Cyrillic, Indic, Thai, CJK and Hangul → LTR;
/// - everything else (digits, ASCII punctuation, Arabic-Indic and Persian
///   digits, spaces, emoji, marks) is neutral and skipped, so `"۱۴"` alone is
///   LTR, exactly like a bare number is laid out in practice.
///
/// Arabic-script *letters* are separated from the digits and punctuation that
/// share their blocks on purpose: `U+06F0..U+06F9` (Persian digits) must not
/// drag a number or a count into RTL layout.
library;

import 'package:material_ui/material_ui.dart';

/// True when [text]'s first strong character belongs to a right-to-left script.
bool startsRightToLeft(String? text) {
  if (text == null || text.isEmpty) return false;
  for (final rune in text.runes) {
    if (_isRightToLeftLetter(rune)) return true;
    if (_isLeftToRightLetter(rune)) return false;
  }
  return false;
}

/// [TextDirection] for content rendered inside a possibly-RTL interface.
TextDirection contentTextDirection(String? text) =>
    startsRightToLeft(text) ? TextDirection.rtl : TextDirection.ltr;

/// Wraps [child] in the content direction of [text].
///
/// Use around a content subtree (one transcript line, one subtitle cue) so
/// nested rows, leading icons, and text alignment all agree with the string's
/// own direction instead of the interface's.
Widget contentDirectionality({
  required String? text,
  required Widget child,
}) => Directionality(textDirection: contentTextDirection(text), child: child);

/// Arabic-script and Hebrew letters — strong RTL.
bool _isRightToLeftLetter(int rune) {
  if (rune >= 0x0620 && rune <= 0x064A) return true; // Arabic letters
  if (rune >= 0x066E && rune <= 0x06D3) return true; // Arabic letters (ext.)
  if (rune == 0x06D5) return true; // AE
  if (rune == 0x06E5 || rune == 0x06E6) return true; // small waw / yeh
  if (rune == 0x06EE || rune == 0x06EF) return true; // dal / reh with tah
  if (rune >= 0x06FA && rune <= 0x06FF) return true; // Arabic letters (ext.)
  if (rune >= 0x0750 && rune <= 0x077F) return true; // Arabic Supplement
  if (rune >= 0x08A0 && rune <= 0x08FF) return true; // Arabic Extended-A
  if (rune >= 0xFB50 && rune <= 0xFDFF) return true; // Presentation Forms-A
  if (rune >= 0xFE70 && rune <= 0xFEFF) return true; // Presentation Forms-B
  if (rune >= 0x0590 && rune <= 0x05FF) return true; // Hebrew
  if (rune >= 0xFB1D && rune <= 0xFB4F) return true; // Hebrew presentation
  return false;
}

/// Latin, Greek, Cyrillic, Indic, Thai/Lao, CJK and Hangul — strong LTR.
bool _isLeftToRightLetter(int rune) {
  if (rune >= 0x0041 && rune <= 0x005A) return true; // A–Z
  if (rune >= 0x0061 && rune <= 0x007A) return true; // a–z
  if (rune >= 0x00C0 && rune <= 0x02AF) return true; // Latin supplements
  if (rune >= 0x0370 && rune <= 0x052F) return true; // Greek, Cyrillic
  if (rune >= 0x0900 && rune <= 0x0DFF) return true; // Indic
  if (rune >= 0x0E00 && rune <= 0x0EFF) return true; // Thai, Lao
  if (rune >= 0x3040 && rune <= 0x30FF) return true; // Hiragana, Katakana
  if (rune >= 0x3400 && rune <= 0x9FFF) return true; // CJK ideographs
  if (rune >= 0xAC00 && rune <= 0xD7AF) return true; // Hangul
  return false;
}
