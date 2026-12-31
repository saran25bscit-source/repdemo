import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/shift.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  static const _storageKey = 'shiftaid_shifts';

  List<EmergencyShift> _shifts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadShifts();
  }

  Future<void> _loadShifts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _shifts = decoded
          .map((e) => EmergencyShift.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  Future<void> _saveShifts() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(_shifts.map((s) => s.toJson()).toList()),
    );
  }

  Future<void> _openShiftEditor({EmergencyShift? existing}) async {
    final titleController = TextEditingController(text: existing?.title ?? '');
    final dateController = TextEditingController(text: existing?.date ?? '');
    final timeController = TextEditingController(text: existing?.time ?? '');
    final locationController = TextEditingController(text: existing?.location ?? '');
    final volunteersController = TextEditingController(
      text: existing?.volunteers.join(', ') ?? '',
    );
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(existing == null ? 'New Emergency Shift' : 'Edit Shift'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Shift title',
                    hintText: 'Flood Relief Desk',
                    prefixIcon: Icon(Icons.title_rounded),
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v?.trim().isEmpty ?? true) ? 'Title is required.' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: dateController,
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'Date',
                    hintText: 'Select date',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                    border: OutlineInputBorder(),
                  ),
                  onTap: () async {
                    final now = DateTime.now();
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: now,
                      firstDate: now.subtract(const Duration(days: 30)),
                      lastDate: now.add(const Duration(days: 365)),
                    );
                    if (picked != null) {
                      dateController.text =
                          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
                    }
                  },
                  validator: (v) =>
                      (v?.trim().isEmpty ?? true) ? 'Date is required.' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: timeController,
                  readOnly: true,
                  decoration: const InputDecoration(
                    labelText: 'Time',
                    hintText: 'Select time',
                    prefixIcon: Icon(Icons.access_time_outlined),
                    border: OutlineInputBorder(),
                  ),
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (picked != null && context.mounted) {
                      timeController.text = picked.format(context);
                    }
                  },
                  validator: (v) =>
                      (v?.trim().isEmpty ?? true) ? 'Time is required.' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                    hintText: 'Zone B Shelter',
                    prefixIcon: Icon(Icons.location_on_outlined),
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v?.trim().isEmpty ?? true) ? 'Location is required.' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: volunteersController,
                  decoration: const InputDecoration(
                    labelText: 'Volunteers (comma-separated)',
                    hintText: 'Asha, Ravi, Meera',
                    prefixIcon: Icon(Icons.groups_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.of(context).pop(true);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved != true) return;
    final volunteers = volunteersController.text
        .split(',')
        .map((v) => v.trim())
        .where((v) => v.isNotEmpty)
        .toList();

    final shift = EmergencyShift(
      id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: titleController.text.trim(),
      date: dateController.text.trim(),
      time: timeController.text.trim(),
      location: locationController.text.trim(),
      volunteers: volunteers,
    );

    setState(() {
      if (existing == null) {
        _shifts.add(shift);
      } else {
        final idx = _shifts.indexWhere((s) => s.id == existing.id);
        if (idx != -1) _shifts[idx] = shift;
      }
    });
    await _saveShifts();
  }

  Future<void> _deleteShift(EmergencyShift shift) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete shift?'),
        content: Text('Remove "${shift.title}" from the schedule?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    setState(() => _shifts.removeWhere((s) => s.id == shift.id));
    await _saveShifts();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Shift Planner')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openShiftEditor(),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Shift'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _shifts.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.event_note_rounded, size: 42, color: colors.primary),
                            const SizedBox(height: 12),
                            Text('No shifts planned yet', style: textTheme.titleLarge),
                            const SizedBox(height: 6),
                            Text(
                              'Tap Add Shift to schedule date, time, location, and volunteers.',
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: _shifts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final s = _shifts[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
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
                                      Text(s.title, style: textTheme.titleMedium),
                                      Text(
                                        '${s.date}  •  ${s.time}',
                                        style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined),
                                  tooltip: 'Edit',
                                  onPressed: () => _openShiftEditor(existing: s),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: 'Delete',
                                  onPressed: () => _deleteShift(s),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.location_on_outlined, size: 16),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(s.location, style: textTheme.bodyMedium),
                                ),
                              ],
                            ),
                            if (s.volunteers.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: s.volunteers
                                    .map((v) => Chip(
                                          avatar: const Icon(Icons.person_outline, size: 16),
                                          label: Text(v, style: const TextStyle(fontSize: 12)),
                                          visualDensity: VisualDensity.compact,
                                        ))
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
