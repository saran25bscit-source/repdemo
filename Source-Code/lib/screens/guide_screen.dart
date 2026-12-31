import 'package:material_ui/material_ui.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    const tips = [
      (Icons.checklist_rounded, 'Pre-shift checklist', 'Confirm roster updates and pending tasks before starting.'),
      (Icons.sync_alt_rounded, 'Smooth handovers', 'Summarize urgent notes clearly for the incoming team.'),
      (Icons.battery_charging_full_rounded, 'Take scheduled breaks', 'Track rest periods to stay focused across long shifts.'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Shift Guide')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final padding = isWide ? 32.0 : 20.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: ListView.separated(
                padding: EdgeInsets.all(padding),
                itemCount: tips.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final (icon, title, subtitle) = tips[index];
                  return Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icon, color: colors.primary),
                      ),
                      title: Text(title, style: textTheme.titleMedium),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(subtitle, style: textTheme.bodyMedium),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
