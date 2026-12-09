import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/backend_provider.dart';
import '../utils/insets.dart';

/// Asks, once, whether the app may use CountScore's public server.
///
/// The screen names the server, says who runs it and what this device would
/// send, and that nothing has been sent yet. It answers true only on Accept;
/// it stores nothing itself — [ensureServer] and Settings → Server do, on a
/// true answer. Declining stores nothing either, so the offer stays: the next
/// connected feature the user opens asks again.
class ServerConsentScreen extends StatelessWidget {
  const ServerConsentScreen({super.key});

  /// Pushes the screen and returns whether the user accepted.
  static Future<bool> show(BuildContext context) async {
    final accepted = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const ServerConsentScreen(),
      ),
    );
    return accepted ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final host = Uri.parse(BackendProvider.defaultServer).host;
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        // A Column, not a lazy ListView: a short page whose buttons must exist
        // even when the text pushes them below the fold.
        child: SingleChildScrollView(
          padding: withBottomInset(
            context,
            const EdgeInsets.fromLTRB(24, 0, 24, 24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.cloud_outlined,
                size: 48,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.serverConsentTitle,
                key: const Key('server_consent_title'),
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.serverConsentBody(host),
                key: const Key('server_consent_body'),
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 12),
              Text(l10n.serverConsentLimits, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 32),
              FilledButton(
                key: const Key('server_consent_accept'),
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.serverConsentAccept),
              ),
              const SizedBox(height: 8),
              TextButton(
                key: const Key('server_consent_decline'),
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.serverConsentDecline),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Makes sure a server is configured before a connected feature sends
/// anything, and answers whether one is.
///
/// A configured server — the default once accepted, or any other — answers
/// true at once. An install offered the default shows [ServerConsentScreen]
/// and stores [BackendProvider.defaultServer] only on Accept. Anything else (a
/// server the user turned off) answers false without asking: a stored choice
/// is never replaced by the default.
Future<bool> ensureServer(BuildContext context) async {
  final backend = context.read<BackendProvider>();
  if (backend.isConfigured) return true;
  if (!backend.offersDefault) return false;
  if (!await ServerConsentScreen.show(context)) return false;
  await backend.setBaseUrl(BackendProvider.defaultServer);
  return true;
}
