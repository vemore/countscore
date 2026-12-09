import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/app_update.dart';

/// Offers the Android user the newer version Google Play has, through Play's
/// flexible in-app update flow.
///
/// Once, after the first frame: if Play has an update the flexible flow allows,
/// a snackbar — the same one as the PWA's reload prompt (`PwaUpdateListener`),
/// plus a close icon — offers *Update*. Play then shows its own consent sheet
/// and downloads in the background while the app keeps running; when the
/// download is done a second snackbar offers *Restart*, which installs it
/// (`completeUpdate`). Closing the *Update* snackbar, by its icon or a swipe,
/// or declining or cancelling the download, puts the update off for
/// [AppUpdatePrompt.snoozePeriod]. Closing *Restart* hides it for this run only:
/// a downloaded update waits on the device until `completeUpdate`, so it is
/// offered again at the next start. Never a forced update.
///
/// Does nothing on the web, in a debug build or on an install not from Play
/// ([PlayAppUpdateSource]).
class AppUpdateListener extends StatefulWidget {
  const AppUpdateListener({
    super.key,
    required this.messengerKey,
    required this.child,
    this.prompt,
  });

  final GlobalKey<ScaffoldMessengerState> messengerKey;
  final Widget child;

  /// The snooze policy and the Play source; tests pass one over a fake source.
  final AppUpdatePrompt? prompt;

  @override
  State<AppUpdateListener> createState() => _AppUpdateListenerState();
}

class _AppUpdateListenerState extends State<AppUpdateListener> {
  late final AppUpdatePrompt _prompt = widget.prompt ?? AppUpdatePrompt();
  bool _downloading = false;

  @override
  void initState() {
    super.initState();
    // After the first frame: the messenger and the localizations exist by then.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_check());
    });
  }

  Future<void> _check() async {
    final status = await _prompt.pending();
    if (!mounted) return;
    switch (status) {
      case AppUpdateStatus.available:
        _offer(
          (l10n) => l10n.appUpdateAvailable,
          (l10n) => l10n.appUpdateDownload,
          _download,
          snoozeOnDismiss: true,
        );
      case AppUpdateStatus.downloaded:
        _offerRestart();
      case AppUpdateStatus.none:
        break;
    }
  }

  Future<void> _download() async {
    if (_downloading) return;
    _downloading = true;
    final downloaded = await _prompt.source.download();
    _downloading = false;
    if (downloaded) {
      if (mounted) _offerRestart();
    } else {
      // Declined in Play's sheet, cancelled or failed: put off like a dismissal.
      await _prompt.snooze();
    }
  }

  void _offerRestart() => _offer(
        (l10n) => l10n.appUpdateDownloaded,
        (l10n) => l10n.appUpdateRestart,
        () => unawaited(_prompt.source.completeUpdate()),
        snoozeOnDismiss: false,
      );

  void _offer(
    String Function(AppLocalizations) message,
    String Function(AppLocalizations) action,
    VoidCallback onPressed, {
    required bool snoozeOnDismiss,
  }) {
    final messenger = widget.messengerKey.currentState;
    final l10n = AppLocalizations.of(context);
    if (messenger == null || l10n == null) return;
    final shown = messenger.showSnackBar(
      SnackBar(
        content: Text(message(l10n)),
        persist: true,
        showCloseIcon: true,
        action: SnackBarAction(label: action(l10n), onPressed: onPressed),
      ),
    );
    if (!snoozeOnDismiss) return;
    unawaited(shown.closed.then((reason) {
      if (reason == SnackBarClosedReason.dismiss ||
          reason == SnackBarClosedReason.swipe) {
        unawaited(_prompt.snooze());
      }
    }));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
