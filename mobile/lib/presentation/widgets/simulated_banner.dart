import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/bindings.dart';

/// Visible whenever any mock (sensor, vision, time sync) is bound (spec 3.2).
class SimulatedBanner extends ConsumerWidget {
  const SimulatedBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(anyMockActiveProvider)) return const SizedBox.shrink();
    return Semantics(
      label: 'Simulated data: sensors and vision are mocked',
      child: Container(
        width: double.infinity,
        color: Theme.of(context).colorScheme.tertiaryContainer,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Row(
          children: [
            Icon(Icons.science_outlined, size: 18, color: Theme.of(context).colorScheme.onTertiaryContainer),
            const SizedBox(width: 8),
            Text(
              'SIMULATED',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onTertiaryContainer,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4,
                fontSize: 12,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Demo sensor and camera data',
                style: TextStyle(color: Theme.of(context).colorScheme.onTertiaryContainer, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
