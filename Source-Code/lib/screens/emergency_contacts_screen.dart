import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class _EmergencyContact {
  const _EmergencyContact({
    required this.name,
    required this.number,
    required this.description,
    required this.icon,
  });

  final String name;
  final String number;
  final String description;
  final IconData icon;
}

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  static const _contacts = [
    _EmergencyContact(
      name: 'National Emergency',
      number: '112',
      description: 'Unified pan-India emergency response number',
      icon: Icons.emergency_rounded,
    ),
    _EmergencyContact(
      name: 'Police',
      number: '100',
      description: 'Immediate police assistance and law enforcement',
      icon: Icons.local_police_rounded,
    ),
    _EmergencyContact(
      name: 'Fire Brigade',
      number: '101',
      description: 'Fire rescue and hazardous incident response',
      icon: Icons.local_fire_department_rounded,
    ),
    _EmergencyContact(
      name: 'Ambulance',
      number: '108',
      description: '24x7 emergency medical and ambulance service',
      icon: Icons.medical_services_rounded,
    ),
    _EmergencyContact(
      name: 'Disaster Management (NDMA)',
      number: '1078',
      description: 'National Disaster Management Authority helpline',
      icon: Icons.health_and_safety_rounded,
    ),
    _EmergencyContact(
      name: 'Women Helpline',
      number: '1091',
      description: '24x7 support and safety assistance for women',
      icon: Icons.support_agent_rounded,
    ),
    _EmergencyContact(
      name: 'Child Helpline',
      number: '1098',
      description: 'Emergency support and protection for children',
      icon: Icons.child_care_rounded,
    ),
    _EmergencyContact(
      name: 'LPG Gas Leak',
      number: '1906',
      description: '24x7 emergency gas leakage helpline',
      icon: Icons.warning_amber_rounded,
    ),
    _EmergencyContact(
      name: 'Railway Helpline',
      number: '139',
      description: 'Railway security and medical emergency support',
      icon: Icons.train_rounded,
    ),
  ];

  Future<void> _callContact(BuildContext context, _EmergencyContact contact) async {
    await Clipboard.setData(ClipboardData(text: contact.number));
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call ${contact.name}'),
        content: Text(
          'Dial ${contact.number} from your phone app.\n\nThe number has been copied to your clipboard.',
        ),
        actions: [
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.check_rounded),
            label: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Contacts')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final padding = isWide ? 32.0 : 20.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 840),
              child: ListView.separated(
                padding: EdgeInsets.all(padding),
                itemCount: _contacts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final contact = _contacts[index];
                  return Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(contact.icon, color: colors.primary),
                      ),
                      title: Text(contact.name, style: textTheme.titleMedium),
                      subtitle: Text(contact.description, style: textTheme.bodyMedium?.copyWith(fontSize: 12)),
                      trailing: FilledButton.icon(
                        onPressed: () => _callContact(context, contact),
                        icon: const Icon(Icons.call_rounded, size: 18),
                        label: Text(contact.number),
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
