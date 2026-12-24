import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../presentation/auth/auth_screen.dart';
import '../presentation/coach/coach_screen.dart';
import '../presentation/library/library_screen.dart';
import '../presentation/shell/home_shell.dart';
import '../presentation/stats/stats_screen.dart';
import '../presentation/track/track_screen.dart';
import '../presentation/session/session_tab.dart';
import 'session.dart';
import 'theme.dart';

/// Tabs of the signed-in app: the four ported v1 screens (step 5c).
List<ShellPage> appPages() => [
      ShellPage('Track', Icons.today_outlined, () => const TrackScreen()),
      ShellPage('Session', Icons.monitor_heart_outlined, () => const SessionTab()),
      ShellPage('Library', Icons.fitness_center, () => const LibraryScreen()),
      ShellPage('Stats', Icons.insights_outlined, () => const StatsScreen()),
      ShellPage('Coach', Icons.sports_outlined, () => const CoachScreen()),
    ];

class MrFitApp extends ConsumerWidget {
  const MrFitApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    return MaterialApp(
      title: 'MR-Fit',
      debugShowCheckedModeBanner: false,
      theme: mrFitTheme(),
      darkTheme: mrFitTheme(),
      themeMode: ThemeMode.dark,
      home: switch (session) {
        AsyncData(value: SessionState(status: SessionStatus.signedIn)) => HomeShell(pages: appPages()),
        AsyncData(:final value) => AuthScreen(key: ValueKey(value.notice), notice: value.notice),
        AsyncError() => const AuthScreen(notice: 'Could not read the saved session. Please sign in.'),
        _ => const _BootScreen(),
      },
    );
  }
}
class _BootScreen extends StatelessWidget {
  const _BootScreen();

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.monitor_heart_outlined, size: 48, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 16),
              Text('MR-Fit', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 20),
              const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
            ],
          ),
        ),
      );
}
