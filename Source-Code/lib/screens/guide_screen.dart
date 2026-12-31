import 'package:material_ui/material_ui.dart';

import 'checklist_screen.dart';

class _DisasterGuide {
  const _DisasterGuide({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.before,
    required this.during,
    required this.after,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> before;
  final List<String> during;
  final List<String> after;
}

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const _guides = [
    _DisasterGuide(
      title: 'Floods',
      subtitle: 'Rising water & heavy rainfall safety',
      icon: Icons.water_drop_rounded,
      before: [
        'Keep an emergency kit with clean water, food, flashlight, and medicines.',
        'Save important documents in a waterproof bag.',
        'Identify the nearest high-ground shelter route.',
      ],
      during: [
        'Move immediately to higher ground if water begins rising.',
        'Avoid walking or driving through moving floodwater.',
        'Turn off main electricity if water enters the building.',
      ],
      after: [
        'Stay away from damaged power lines and flooded basements.',
        'Boil or purify water before drinking.',
        'Check for structural damage before returning indoors.',
      ],
    ),
    _DisasterGuide(
      title: 'Earthquakes',
      subtitle: 'Drop, Cover, and Hold On',
      icon: Icons.terrain_rounded,
      before: [
        'Secure heavy shelves, cabinets, and appliances to walls.',
        'Know safe spots under sturdy tables away from windows.',
        'Keep shoes and a flashlight near your bed.',
      ],
      during: [
        'Drop to your hands and knees, cover your head and neck, and hold on.',
        'Stay away from glass, outer walls, and hanging objects.',
        'If outdoors, move to an open area away from buildings and poles.',
      ],
      after: [
        'Expect aftershocks and move cautiously.',
        'Check for gas leaks and avoid using open flames.',
        'Use text messages instead of calls to keep lines clear.',
      ],
    ),
    _DisasterGuide(
      title: 'Cyclones',
      subtitle: 'High winds & storm surge readiness',
      icon: Icons.cyclone_rounded,
      before: [
        'Trim loose tree branches and secure outdoor items.',
        'Charge phones and power banks completely.',
        'Board or reinforce windows and prepare drinking water.',
      ],
      during: [
        'Stay indoors away from windows and skylights.',
        'Follow official evacuation orders immediately.',
        'Keep a battery radio or phone handy for weather alerts.',
      ],
      after: [
        'Wait for official clearance before stepping outside.',
        'Watch for fallen trees, debris, and downed cables.',
        'Avoid standing water near damaged infrastructure.',
      ],
    ),
    _DisasterGuide(
      title: 'Fires',
      subtitle: 'Evacuation & smoke protection',
      icon: Icons.local_fire_department_rounded,
      before: [
        'Test smoke alarms regularly and replace batteries.',
        'Keep exit doors and stairways clear at all times.',
        'Know two ways out of every room.',
      ],
      during: [
        'Evacuate immediately using stairs, never elevators.',
        'Stay low beneath smoke and cover your nose with a cloth.',
        'If clothes catch fire: Stop, Drop, and Roll.',
      ],
      after: [
        'Never re-enter a burning building until cleared by firefighters.',
        'Call emergency services for any injuries or smoke inhalation.',
        'Document damage safely once the area is declared secure.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Disaster Safety Guide'),
        actions: [
          IconButton(
            icon: const Icon(Icons.checklist_rounded),
            tooltip: 'Preparedness Checklist',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ChecklistScreen()),
              );
            },
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final padding = isWide ? 32.0 : 20.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 840),
              child: ListView.separated(
                padding: EdgeInsets.all(padding),
                itemCount: _guides.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final guide = _guides[index];
                  return Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      leading: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(guide.icon, color: colors.primary, size: 26),
                      ),
                      title: Text(guide.title, style: textTheme.titleLarge),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(guide.subtitle, style: textTheme.bodyMedium),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => _DisasterDetailScreen(guide: guide),
                          ),
                        );
                      },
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

class _DisasterDetailScreen extends StatelessWidget {
  const _DisasterDetailScreen({required this.guide});

  final _DisasterGuide guide;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('${guide.title} Safety')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(guide.icon, color: colors.primary, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(guide.title, style: textTheme.headlineMedium),
                        const SizedBox(height: 4),
                        Text(guide.subtitle, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _SafetySection(title: 'Before', icon: Icons.shield_outlined, items: guide.before),
          const SizedBox(height: 12),
          _SafetySection(title: 'During', icon: Icons.warning_amber_rounded, items: guide.during),
          const SizedBox(height: 12),
          _SafetySection(title: 'After', icon: Icons.check_circle_outline_rounded, items: guide.after),
        ],
      ),
    );
  }
}

class _SafetySection extends StatelessWidget {
  const _SafetySection({
    required this.title,
    required this.icon,
    required this.items,
  });

  final String title;
  final IconData icon;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: colors.primary, size: 22),
                const SizedBox(width: 8),
                Text(title, style: textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 12),
            for (final item in items) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  ', style: TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: Text(item, style: textTheme.bodyMedium)),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ],
        ),
      ),
    );
  }
}
