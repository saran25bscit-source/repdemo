import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/shift.dart';
import '../models/task_item.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  static const _shiftsKey = 'shiftaid_shifts';
  static const _tasksKey = 'shiftaid_tasks';

  DateTime _selectedDate = DateTime.now();
  List<EmergencyShift> _shifts = [];
  List<TaskItem> _tasks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  String _formatDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final shiftsRaw = prefs.getString(_shiftsKey);
    final tasksRaw = prefs.getString(_tasksKey);

    final loadedShifts = <EmergencyShift>[];
    if (shiftsRaw != null && shiftsRaw.isNotEmpty) {
      final decoded = jsonDecode(shiftsRaw) as List<dynamic>;
      loadedShifts.addAll(
        decoded.map((e) => EmergencyShift.fromJson(Map<String, dynamic>.from(e as Map))),
      );
    }

    final loadedTasks = <TaskItem>[];
    if (tasksRaw != null && tasksRaw.isNotEmpty) {
      final decoded = jsonDecode(tasksRaw) as List<dynamic>;
      loadedTasks.addAll(
        decoded.map((e) => TaskItem.fromJson(Map<String, dynamic>.from(e as Map))),
      );
    }

    if (!mounted) return;
    setState(() {
      _shifts = loadedShifts;
      _tasks = loadedTasks;
      _isLoading = false;
    });
  }

  Future<void> _deleteShift(EmergencyShift shift) async {
    setState(() => _shifts.removeWhere((s) => s.id == shift.id));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_shiftsKey, jsonEncode(_shifts.map((s) => s.toJson()).toList()));
  }

  Future<void> _toggleTask(TaskItem task) async {
    setState(() {
      final idx = _tasks.indexWhere((t) => t.id == task.id);
      if (idx != -1) {
        _tasks[idx] = task.copyWith(isCompleted: !task.isCompleted);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tasksKey, jsonEncode(_tasks.map((t) => t.toJson()).toList()));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final selectedKey = _formatDate(_selectedDate);

    final dayShifts = _shifts.where((s) => s.date == selectedKey).toList();
    final dayTasks = _tasks.where((t) => t.deadline == selectedKey).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Schedule Calendar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: _loadData,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: CalendarDatePicker(
                      initialDate: _selectedDate,
                      firstDate: DateTime.now().subtract(const Duration(days: 90)),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                      onDateChanged: (date) => setState(() => _selectedDate = date),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text('Scheduled for $selectedKey', style: textTheme.titleLarge),
                const SizedBox(height: 12),
                if (dayShifts.isEmpty && dayTasks.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Icon(Icons.event_available_rounded, color: colors.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'No shifts or task deadlines on this date.',
                              style: textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                for (final shift in dayShifts) ...[
                  Card(
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.schedule_rounded, color: colors.primary),
                      ),
                      title: Text(shift.title, style: textTheme.titleMedium),
                      subtitle: Text('${shift.time}  •  ${shift.location}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: 'Remove shift',
                        onPressed: () => _deleteShift(shift),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                for (final task in dayTasks) ...[
                  Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: task.isCompleted,
                        onChanged: (_) => _toggleTask(task),
                      ),
                      title: Text(
                        task.title,
                        style: textTheme.titleMedium?.copyWith(
                          decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      subtitle: Text('Task deadline  •  ${task.priority} priority'),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
    );
  }
}
