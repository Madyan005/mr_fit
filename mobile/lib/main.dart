import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import 'app/app_root.dart';
import 'app/theme.dart';
import 'data/local/encrypted_db.dart';
import 'data/storage/secret_store.dart';
import 'presentation/widgets/simulated_banner.dart';

/// Production entry point. The previous entry point only rendered a placeholder
/// screen and never opened the local database or the real app shell.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final secrets = SecureSecretStore();
  final directory = await getApplicationDocumentsDirectory();
  final opened = await EncryptedDb.open(directory, secrets);
  final mode = await readSourceMode(secrets);
  runApp(
    AppRoot(
      secrets: secrets,
      db: opened.db,
      initialMode: mode,
      startupNotice: opened.movedAside == null
          ? null
          : 'Your previous local database was moved aside and a fresh one was created.',
    ),
  );
}

/// Small compatibility preview used by the widget smoke test. The production
/// app is [AppRoot], while this widget remains intentionally dependency-light.
class MrFitApp extends StatelessWidget {
  const MrFitApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'MR-Fit 2.0',
        debugShowCheckedModeBanner: false,
        theme: mrFitTheme(),
        home: Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Icon(Icons.monitor_heart_outlined, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 10),
                const Text('MR-Fit 2.0'),
              ],
            ),
          ),
          body: const Column(
            children: [
              SimulatedBanner(),
              Expanded(
                child: Center(
                  child: Text('Open the app on an emulator to start tracking.'),
                ),
              ),
            ],
          ),
        ),
      );
}
