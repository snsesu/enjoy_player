/// Full-screen fallback when a widget throws during build (release builds).
library;

import 'package:enjoy_player/core/theme/enjoy_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:enjoy_player/core/recovery/recovery_actions.dart';
import 'package:enjoy_player/core/recovery/recovery_busy_action.dart';
import 'package:enjoy_player/core/recovery/recovery_error_panel.dart';
import 'package:enjoy_player/core/recovery/startup_failure_surface.dart';
import 'package:enjoy_player/l10n/app_localizations.dart';

/// Shown via [ErrorWidget.builder] when the widget tree hits an uncaught error.
class WidgetErrorSurface extends StatefulWidget {
  const WidgetErrorSurface({required this.details, super.key});

  final FlutterErrorDetails details;

  @override
  State<WidgetErrorSurface> createState() => _WidgetErrorSurfaceState();
}

class _WidgetErrorSurfaceState extends State<WidgetErrorSurface>
    with RecoveryBusyAction {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    // `ErrorWidget.builder` also runs for failures *above* `MaterialApp`
    // (bootstrap throws, the generic `EnjoyApp` error branch). There is no
    // Localizations / MediaQuery / Directionality context there, so the rich
    // panel below would throw while building the error surface itself —
    // Flutter then retries it forever and the user sees only a blank window.
    if (l10n == null ||
        Directionality.maybeOf(context) == null ||
        MediaQuery.maybeOf(context) == null) {
      return StartupFailureSurface(
        title: 'Something went wrong',
        message: widget.details.exceptionAsString(),
        hint: 'Take a screenshot of this screen before restarting the app.',
      );
    }

    final cs = Theme.of(context).colorScheme;
    final message = widget.details.exceptionAsString();

    return Material(
      color: cs.surface,
      child: RecoveryErrorLayout(
        children: [
          RecoveryErrorPanel(
            icon: EnjoyIcons.error,
            iconSize: 56,
            title: l10n.widgetErrorTitle,
            subtitle: l10n.widgetErrorSubtitle,
            message: message,
            busy: busy,
            onCopy: _onCopy,
          ),
        ],
      ),
    );
  }

  Future<void> _onCopy() => runBusyAction<bool>(
    () => copyErrorToClipboard(widget.details.exception, widget.details.stack),
    copyErrorShowNotice,
  );
}

/// Installs [ErrorWidget.builder] for release/profile (debug keeps red screen).
void installReleaseWidgetErrorBuilder() {
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return WidgetErrorSurface(details: details);
  };
}
