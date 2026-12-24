import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/bindings.dart';
import 'session_page.dart';

/// Entry tab for the 7-phase velocity-tracked session.
class SessionTab extends ConsumerWidget {
  const SessionTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final mock = ref.watch(anyMockActiveProvider);
    return ListView(padding: const EdgeInsets.all(16), children: [
      Text('Training session', style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text('Measure the rep that matters.', style: t.titleMedium?.copyWith(color: Theme.of(context).colorScheme.primary)),
      const SizedBox(height: 16),
      Card(
        color: Theme.of(context).colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.monitor_heart_outlined, size: 30, color: Theme.of(context).colorScheme.onPrimaryContainer),
            const SizedBox(height: 12),
            Text('A calmer way to lift', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('Connect, calibrate, lift. MR-Fit measures velocity and movement quality, then gives you one clear adjustment for the next set.',
                style: t.bodyMedium),
          ]),
        ),
      ),
      const SizedBox(height: 16),
      Text('How it works', style: t.titleMedium),
      const SizedBox(height: 8),
      const _StepRow(number: '1', title: 'Connect', detail: 'Pair the sensor and check the camera frame.'),
      const _StepRow(number: '2', title: 'Calibrate', detail: 'Tap the bar three times to align timing.'),
      const _StepRow(number: '3', title: 'Lift', detail: 'Start a set and get feedback as you move.'),
      const SizedBox(height: 8),
      if (mock)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text('Demo mode is on. You can try three scripted sets without hardware.', style: t.bodySmall),
        ),
      const SizedBox(height: 20),
      FilledButton.icon(
        key: const Key('session.open'),
        onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SessionPage())),
        icon: const Icon(Icons.play_circle_outline),
        label: const Text('Start session'),
      ),
      if (ref.watch(sourceModeProvider) == SourceMode.mock) ...[
        const SizedBox(height: 12),
        OutlinedButton.icon(
          key: const Key('session.demo'),
          onPressed: () => Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => const SessionPage(demo: true))),
          icon: const Icon(Icons.slideshow_outlined),
          label: const Text('Run scripted demo'),
        ),
        const SizedBox(height: 4),
        Text('Plays the three demo sets through all 7 phases on a timeline of about 7 minutes, with narration. '
            'Tap "Take over" to continue by hand.', style: t.bodySmall),
      ],
    ]);
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.number, required this.title, required this.detail});
  final String number;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
              child: Text(number, style: Theme.of(context).textTheme.labelLarge),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                Text(detail, style: Theme.of(context).textTheme.bodySmall),
              ]),
            ),
          ],
        ),
      );
}
