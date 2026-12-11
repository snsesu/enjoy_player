/// Dependency-free failure/progress surfaces for failures that happen before
/// (or above) the app's Material tree.
library;

import 'package:enjoy_player/core/theme/colors.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:material_ui/material_ui.dart';

/// Full-screen, readable message that needs **no** [Theme], [MediaQuery],
/// [Localizations] or [Directionality] ancestor.
///
/// Why this exists: `installReleaseWidgetErrorBuilder` installs
/// `WidgetErrorSurface` as `ErrorWidget.builder`. That panel needs
/// `AppLocalizations` and `MediaQuery`; when the failure happens above
/// `MaterialApp` — a bootstrap throw, or the generic branch of
/// `_EnjoyAppState._errorBranch` — those ancestors are absent. The panel then
/// throws *while building the error surface*, Flutter rebuilds it, it throws
/// again, and the user gets a permanently blank, frozen window with no way to
/// see what went wrong. This widget only needs the window constraints, so it
/// can always paint a readable message.
class StartupFailureSurface extends StatelessWidget {
  const StartupFailureSurface({
    required this.title,
    required this.message,
    this.hint,
    super.key,
  });

  final String title;
  final String message;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: DefaultTextStyle(
        style: const TextStyle(
          color: AppColors.startupFailureForeground,
          fontSize: 16,
          height: 1.35,
        ),
        child: ColoredBox(
          color: AppColors.startupFailureBackground,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.startupFailureForeground,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      message,
                      style: const TextStyle(
                        color: AppColors.startupFailureMuted,
                        fontSize: 14,
                      ),
                      maxLines: 12,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (hint != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        hint!,
                        style: const TextStyle(
                          color: AppColors.startupFailureMuted,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Full-screen "still starting" frame, mounted before any startup work runs.
///
/// Startup used to call `runApp` only after every plugin, channel and native
/// call had finished. A startup step that never completed therefore produced no
/// frame at all: the Android window stayed plain white, with no error, no log
/// line visible to the user and no way to tell a hang from a crash. This widget
/// is mounted first and needs no binding, theme, localizations or plugin, so
/// the window always shows *something* — and the live [step] value names the
/// step startup reached.
class StartupProgressSurface extends StatelessWidget {
  const StartupProgressSurface({required this.step, super.key});

  /// Human-readable name of the startup step currently running.
  final ValueListenable<String> step;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: DefaultTextStyle(
        style: const TextStyle(
          color: AppColors.startupFailureForeground,
          fontSize: 16,
          height: 1.35,
        ),
        child: ColoredBox(
          color: AppColors.startupFailureBackground,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Enjoy Player',
                    style: TextStyle(
                      color: AppColors.startupFailureForeground,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ValueListenableBuilder<String>(
                    valueListenable: step,
                    builder: (context, value, child) => Text(
                      'Starting… $value',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.startupFailureMuted,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
