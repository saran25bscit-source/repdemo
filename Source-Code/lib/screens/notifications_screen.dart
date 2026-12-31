import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/shift.dart';
import '../models/task_item.dart';

class _AppNotification {
  const _AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.timestamp,
  });

  final String id;
  final String title;
  final String body;
  final String type; // 'shift' | 'deadline' | 'alert'
  final String timestamp;
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const _readKey = 'shiftaid_notifications_read';
  static const _shiftsKey = 'shiftaid_shifts';
  static const _tasksKey = 'shiftaid_tasks';

  List<_AppNotification> _notifications = [];
  Set<String> _readIds = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final readRaw = prefs.getString(_readKey);
    if (readRaw != null && readRaw.isNotEmpty) {
      _readIds = Set<String>.from(jsonDecode(readRaw) as List<dynamic>);
    }

    final items = <_AppNotification>[
      const _AppNotification(
        id: 'alert_rainfall',
        title: 'Heavy Rainfall Advisory',
        body: 'Zone B relief teams confirm supply kits before handover.',
        type: 'alert',
        timestamp: '10m ago',
      ),
    ];

    final shiftsRaw = prefs.getString(_shiftsKey);
    if (shiftsRaw != null && shiftsRaw.isNotEmpty) {
      final decoded = jsonDecode(shiftsRaw) as List<dynamic>;
      for (final e in decoded) {
        final shift = EmergencyShift.fromJson(Map<String, dynamic>.from(e as Map));
        items.add(
          _AppNotification(
            id: 'shift_${shift.id}',
            title: 'Upcoming Shift: ${shift.title}',
            body: '${shift.date} at ${shift.time} • ${shift.location}',
            type: 'shift',
            timestamp: shift.date,
          ),
        );
      }
    }

    final tasksRaw = prefs.getString(_tasksKey);
    if (tasksRaw != null && tasksRaw.isNotEmpty) {
      final decoded = jsonDecode(tasksRaw) as List<dynamic>;
      for (final e in decoded) {
        final task = TaskItem.fromJson(Map<String, dynamic>.from(e as Map));
        if (!task.isCompleted) {
          items.add(
            _AppNotification(
              id: 'task_${task.id}',
              title: 'Task Deadline: ${task.title}',
              body: '${task.priority} priority${task.deadline.isNotEmpty ? ' • Due ${task.deadline}' : ''}',
              type: 'deadline',
              timestamp: task.deadline.isEmpty ? 'Pending' : task.deadline,
            ),
          );
        }
      }
    }

    if (!mounted) return;
    setState(() {
      _notifications = items;
      _isLoading = false;
    });
  }

  Future<void> _saveReadIds() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_readKey, jsonEncode(_readIds.toList()));
  }

  Future<void> _markAsRead(String id) async {
    if (_readIds.contains(id)) return;
    setState(() => _readIds.add(id));
    await _saveReadIds();
  }

  Future<void> _markAllRead() async {
    setState(() {
      _readIds.addAll(_notifications.map((n) => n.id));
    });
    await _saveReadIds();
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'shift':
        return Icons.schedule_rounded;
      case 'deadline':
        return Icons.event_outlined;
      default:
        return Icons.campaign_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final unreadCount = _notifications.where((n) => !_readIds.contains(n.id)).length;

    return Scaffold(
      appBar: AppBar(
        title: Text(unreadCount > 0 ? 'Notifications ($unreadCount)' : 'Notifications'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _notifications.isEmpty
              ? Center(
                  child: Text('No notifications yet.', style: textTheme.bodyMedium),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: _notifications.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final n = _notifications[index];
                    final isRead = _readIds.contains(n.id);
                    return Card(
                      color: isRead ? Colors.white : const Color(0xFFEFF6FF),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primary.withValues(alpha: isRead ? 0.08 : 0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(_iconForType(n.type), color: colors.primary),
                        ),
                        title: Text(
                          n.title,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: isRead ? FontWeight.w500 : FontWeight.w700,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(n.body, style: textTheme.bodyMedium?.copyWith(fontSize: 12)),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(n.timestamp, style: const TextStyle(fontSize: 11)),
                            if (!isRead) ...[
                              const SizedBox(height: 6),
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: colors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                        onTap: () => _markAsRead(n.id),
                      ),
                    );
                  },
                ),
    );
  }
}
