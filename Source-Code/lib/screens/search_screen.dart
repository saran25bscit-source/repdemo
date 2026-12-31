import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/shift.dart';
import '../models/task_item.dart';
import '../models/volunteer.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _queryController = TextEditingController();

  List<Volunteer> _volunteers = [];
  List<EmergencyShift> _shifts = [];
  List<TaskItem> _tasks = [];

  String _category = 'All'; // All | Volunteers | Shifts | Tasks
  String _status = 'All'; // All | Pending | Completed
  String _selectedDate = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    final prefs = await SharedPreferences.getInstance();

    final vRaw = prefs.getString('shiftaid_volunteers');
    if (vRaw != null && vRaw.isNotEmpty) {
      _volunteers = (jsonDecode(vRaw) as List<dynamic>)
          .map((e) => Volunteer.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }

    final sRaw = prefs.getString('shiftaid_shifts');
    if (sRaw != null && sRaw.isNotEmpty) {
      _shifts = (jsonDecode(sRaw) as List<dynamic>)
          .map((e) => EmergencyShift.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }

    final tRaw = prefs.getString('shiftaid_tasks');
    if (tRaw != null && tRaw.isNotEmpty) {
      _tasks = (jsonDecode(tRaw) as List<dynamic>)
          .map((e) => TaskItem.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }

    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now.subtract(const Duration(days: 90)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate =
            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final q = _queryController.text.trim().toLowerCase();

    final matchedVolunteers = (_category == 'All' || _category == 'Volunteers')
        ? _volunteers.where((v) {
            if (_selectedDate.isNotEmpty || _status != 'All') return false;
            if (q.isEmpty) return true;
            return v.name.toLowerCase().contains(q) ||
                v.skills.any((s) => s.toLowerCase().contains(q)) ||
                v.availability.toLowerCase().contains(q);
          }).toList()
        : <Volunteer>[];

    final matchedShifts = (_category == 'All' || _category == 'Shifts')
        ? _shifts.where((s) {
            if (_selectedDate.isNotEmpty && s.date != _selectedDate) return false;
            if (_status == 'Completed') return false;
            if (q.isEmpty) return true;
            return s.title.toLowerCase().contains(q) ||
                s.location.toLowerCase().contains(q) ||
                s.volunteers.any((v) => v.toLowerCase().contains(q));
          }).toList()
        : <EmergencyShift>[];

    final matchedTasks = (_category == 'All' || _category == 'Tasks')
        ? _tasks.where((t) {
            if (_selectedDate.isNotEmpty && t.deadline != _selectedDate) return false;
            if (_status == 'Pending' && t.isCompleted) return false;
            if (_status == 'Completed' && !t.isCompleted) return false;
            if (q.isEmpty) return true;
            return t.title.toLowerCase().contains(q) ||
                t.description.toLowerCase().contains(q) ||
                t.priority.toLowerCase().contains(q);
          }).toList()
        : <TaskItem>[];

    final hasResults =
        matchedVolunteers.isNotEmpty || matchedShifts.isNotEmpty || matchedTasks.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Search & Filter')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
                  child: TextField(
                    controller: _queryController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search volunteers, shifts, tasks...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _queryController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded),
                              onPressed: () {
                                _queryController.clear();
                                setState(() {});
                              },
                            )
                          : null,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  child: Row(
                    children: [
                      for (final cat in ['All', 'Volunteers', 'Shifts', 'Tasks']) ...[
                        ChoiceChip(
                          label: Text(cat),
                          selected: _category == cat,
                          onSelected: (_) => setState(() => _category = cat),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _status,
                          decoration: const InputDecoration(
                            labelText: 'Status',
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'All', child: Text('All')),
                            DropdownMenuItem(value: 'Pending', child: Text('Pending')),
                            DropdownMenuItem(value: 'Completed', child: Text('Completed')),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => _status = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: _pickDate,
                        icon: const Icon(Icons.calendar_today_outlined, size: 16),
                        label: Text(_selectedDate.isEmpty ? 'Date' : _selectedDate),
                      ),
                      if (_selectedDate.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          tooltip: 'Clear date',
                          onPressed: () => setState(() => _selectedDate = ''),
                        ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: !hasResults
                      ? Center(
                          child: Text(
                            'No matching volunteers, shifts, or tasks.',
                            style: textTheme.bodyMedium,
                          ),
                        )
                      : ListView(
                          padding: const EdgeInsets.all(20),
                          children: [
                            for (final v in matchedVolunteers) ...[
                              Card(
                                child: ListTile(
                                  leading: Icon(Icons.person_rounded, color: colors.primary),
                                  title: Text(v.name, style: textTheme.titleMedium),
                                  subtitle: Text('Volunteer • ${v.availability}'),
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                            for (final s in matchedShifts) ...[
                              Card(
                                child: ListTile(
                                  leading: Icon(Icons.schedule_rounded, color: colors.primary),
                                  title: Text(s.title, style: textTheme.titleMedium),
                                  subtitle: Text('Shift • ${s.date} at ${s.time} • ${s.location}'),
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                            for (final t in matchedTasks) ...[
                              Card(
                                child: ListTile(
                                  leading: Icon(
                                    t.isCompleted
                                        ? Icons.check_circle_rounded
                                        : Icons.radio_button_unchecked_rounded,
                                    color: colors.primary,
                                  ),
                                  title: Text(t.title, style: textTheme.titleMedium),
                                  subtitle: Text(
                                    'Task • ${t.isCompleted ? 'Completed' : 'Pending'} • ${t.priority}'
                                    '${t.deadline.isNotEmpty ? ' • Due ${t.deadline}' : ''}',
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ],
                        ),
                ),
              ],
            ),
    );
  }
}
