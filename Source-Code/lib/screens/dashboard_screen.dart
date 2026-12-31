import 'package:material_ui/material_ui.dart';

import 'calendar_screen.dart';
import 'emergency_contacts_screen.dart';
import 'notifications_screen.dart';
import 'profile_settings_screen.dart';
import 'progress_dashboard_screen.dart';
import 'search_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onCalculate,
    this.onOpenHistory,
    this.onOpenGuide,
  });

  final VoidCallback onCalculate;
  final VoidCallback? onOpenHistory;
  final VoidCallback? onOpenGuide;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final horizontalPadding = isWide ? 32.0 : 20.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: ListView(
                padding: EdgeInsets.fromLTRB(horizontalPadding, 20, horizontalPadding, 28),
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(Icons.health_and_safety_rounded, color: colors.primary, size: 26),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ShiftAid', style: textTheme.headlineMedium),
                            Text(
                              'Disaster safety & volunteer planning',
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const ProgressDashboardScreen()),
                          );
                        },
                        icon: const Icon(Icons.bar_chart_rounded),
                        tooltip: 'Programs Tracking',
                      ),
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const SearchScreen()),
                          );
                        },
                        icon: const Icon(Icons.search_rounded),
                        tooltip: 'Search',
                      ),
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                          );
                        },
                        icon: const Icon(Icons.notifications_outlined),
                        tooltip: 'Notifications',
                      ),
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const ProfileSettingsScreen()),
                          );
                        },
                        icon: const Icon(Icons.person_outline_rounded),
                        tooltip: 'Profile & Settings',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Emergency Update Banner
                  Card(
                    color: const Color(0xFFE3F2FD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: const BorderSide(color: Color(0xFF90CAF9)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1565C0),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.campaign_rounded, color: Colors.white, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'Emergency Update',
                                      style: textTheme.titleMedium?.copyWith(color: const Color(0xFF0D47A1)),
                                    ),
                                    const Spacer(),
                                    const Text(
                                      '10m ago',
                                      style: TextStyle(fontSize: 12, color: Color(0xFF1565C0)),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Heavy rainfall advisory in Zone B. Relief teams confirm supply kits before the 02:00 PM handover.',
                                  style: TextStyle(fontSize: 13, color: Color(0xFF1F3650), height: 1.4),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Quick Access Buttons
                  Text('Quick Access', style: textTheme.titleLarge),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: isWide ? 4 : 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: isWide ? 2.4 : 2.2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _QuickActionButton(
                        icon: Icons.add_task_rounded,
                        label: 'Plan Shift',
                        onTap: onCalculate,
                      ),
                      _QuickActionButton(
                        icon: Icons.calendar_month_rounded,
                        label: 'Calendar',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const CalendarScreen()),
                          );
                        },
                      ),
                      _QuickActionButton(
                        icon: Icons.menu_book_rounded,
                        label: 'Safety Guide',
                        onTap: onOpenGuide ?? onCalculate,
                      ),
                      _QuickActionButton(
                        icon: Icons.call_rounded,
                        label: 'Contacts',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const EmergencyContactsScreen()),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Upcoming Shifts
                  Text('Upcoming Shifts', style: textTheme.titleLarge),
                  const SizedBox(height: 12),
                  const _ShiftCard(
                    title: 'Morning Relief Coordination',
                    time: '09:00 AM - 01:00 PM',
                    location: 'Zone A Command Hub',
                    status: 'Active',
                  ),
                  const SizedBox(height: 10),
                  const _ShiftCard(
                    title: 'Supply Kit Distribution',
                    time: '02:00 PM - 06:00 PM',
                    location: 'Zone B Shelter',
                    status: 'Upcoming',
                  ),
                  const SizedBox(height: 24),

                  // Priority Tasks
                  Text('Priority Tasks', style: textTheme.titleLarge),
                  const SizedBox(height: 12),
                  const _TaskCard(
                    icon: Icons.inventory_2_outlined,
                    title: 'Verify first-aid kit inventory',
                    subtitle: 'Due before 12:30 PM handover',
                    priority: 'High',
                  ),
                  const SizedBox(height: 10),
                  const _TaskCard(
                    icon: Icons.phone_in_talk_outlined,
                    title: 'Confirm radio check with Zone B lead',
                    subtitle: 'Scheduled for 01:45 PM',
                    priority: 'Medium',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: colors.primary, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShiftCard extends StatelessWidget {
  const _ShiftCard({
    required this.title,
    required this.time,
    required this.location,
    required this.status,
  });

  final String title;
  final String time;
  final String location;
  final String status;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isActive = status == 'Active';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.schedule_rounded, color: colors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text('$time  •  $location', style: textTheme.bodyMedium?.copyWith(fontSize: 12)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFFE3F2FD) : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isActive ? const Color(0xFF1565C0) : const Color(0xFF475569),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.priority,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String priority;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: colors.primary, size: 20),
        ),
        title: Text(title, style: textTheme.titleMedium),
        subtitle: Text(subtitle, style: textTheme.bodyMedium?.copyWith(fontSize: 12)),
        trailing: Text(
          priority,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: priority == 'High' ? const Color(0xFF0D47A1) : const Color(0xFF5C6F84),
          ),
        ),
      ),
    );
  }
}
