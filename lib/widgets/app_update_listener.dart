import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/app_update.dart';

/// Offers the Android user the newer version Google Play has, through Play's
/// flexible in-app update flow.
///
/// Once, after the first frame: if Play has an update the flexible flow allows,
/// a [MaterialBanner] at the top of the screen offers *Update* and *Close*.
/// Play then shows its own consent sheet and downloads in the background while
/// the app keeps running; when the download is done a second banner offers
/// *Restart*, which installs it (`completeUpdate`).
///
/// *Close* on the *Update* banner, or a download declined, cancelled or failed,
/// puts the update off for [AppUpdatePrompt.snoozePeriod]. *Close* on *Restart*
/// hides it for this run only: a downloaded update waits on the device until
/// `completeUpdate`, so it is offered again at the next start. Never a forced
/// update.
///
/// A banner, not a snackbar: `ScaffoldMessenger` queues snackbars one at a
/// time, so a persistent update snackbar would hold back every other snackbar
/// of the app; banners have their own queue. The banner goes through the app's
/// messenger ([AppUpdateListener.messengerKey]). The messenger refuses a banner
/// while no `Scaffold` is mounted, so until one is the offer waits, re-checked
/// once per frame.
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
          snoozeOnClose: true,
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
        snoozeOnClose: false,
      );

  /// Whether a `Scaffold` is mounted under the messenger — what
  /// `showMaterialBanner` needs. A tree walk: once per offer when a screen is
  /// up (every screen of the app has a Scaffold), once per frame until then.
  static bool _hasScaffold(BuildContext root) {
    var found = false;
    void visit(Element element) {
      if (found) return;
      if (element is StatefulElement && element.state is ScaffoldState) {
        found = true;
        return;
      }
      element.visitChildren(visit);
    }

    root.visitChildElements(visit);
    return found;
  }

  void _offer(
    String Function(AppLocalizations) message,
    String Function(AppLocalizations) action,
    VoidCallback onPressed, {
    required bool snoozeOnClose,
  }) {
    if (!mounted) return;
    final root = widget.messengerKey.currentContext;
    if (root == null || !_hasScaffold(root)) {
      // No screen to show it on yet: try again after the next frame.
      WidgetsBinding.instance.addPostFrameCallback((_) => _offer(
            message,
            action,
            onPressed,
            snoozeOnClose: snoozeOnClose,
          ));
      return;
    }
    final messenger = widget.messengerKey.currentState;
    final l10n = AppLocalizations.of(context);
    final material = Localizations.of<MaterialLocalizations>(
        context, MaterialLocalizations);
    if (messenger == null || l10n == null || material == null) return;
    messenger.showMaterialBanner(
      MaterialBanner(
        content: Text(message(l10n)),
        leading: const Icon(Icons.system_update),
        actions: [
          TextButton(
            onPressed: () {
              messenger.hideCurrentMaterialBanner();
              if (snoozeOnClose) unawaited(_prompt.snooze());
            },
            child: Text(material.closeButtonLabel),
          ),
          TextButton(
            onPressed: () {
              messenger.hideCurrentMaterialBanner();
              onPressed();
            },
            child: Text(action(l10n)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
