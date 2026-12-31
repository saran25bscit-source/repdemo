import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Assignment {
  const _Assignment({
    required this.id,
    required this.volunteerName,
    required this.taskTitle,
    required this.responsibility,
    required this.availability,
    this.status = 'Assigned',
  });

  final String id;
  final String volunteerName;
  final String taskTitle;
  final String responsibility;
  final String availability;
  final String status;

  _Assignment copyWith({String? status}) => _Assignment(
        id: id,
        volunteerName: volunteerName,
        taskTitle: taskTitle,
        responsibility: responsibility,
        availability: availability,
        status: status ?? this.status,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'volunteerName': volunteerName,
        'taskTitle': taskTitle,
        'responsibility': responsibility,
        'availability': availability,
        'status': status,
      };

  factory _Assignment.fromJson(Map<String, dynamic> json) => _Assignment(
        id: json['id'] as String,
        volunteerName: json['volunteerName'] as String,
        taskTitle: json['taskTitle'] as String,
        responsibility: json['responsibility'] as String? ?? '',
        availability: json['availability'] as String? ?? 'Anytime',
        status: json['status'] as String? ?? 'Assigned',
      );
}

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen> {
  static const _storageKey = 'shiftaid_assignments';
  static const _statuses = ['Assigned', 'In Progress', 'Completed'];
  static const _availabilityOptions = [
    'Anytime',
    'Weekdays',
    'Weekends',
    'Emergency Only',
  ];

  List<_Assignment> _assignments = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAssignments();
  }

  Future<void> _loadAssignments() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _assignments = decoded
          .map((e) => _Assignment.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  Future<void> _saveAssignments() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(_assignments.map((a) => a.toJson()).toList()),
    );
  }

  Future<void> _addAssignment() async {
    final volunteerController = TextEditingController();
    final taskController = TextEditingController();
    final responsibilityController = TextEditingController();
    String availability = _availabilityOptions.first;
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Assign Volunteer'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: volunteerController,
                    decoration: const InputDecoration(
                      labelText: 'Volunteer name',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v?.trim().isEmpty ?? true) ? 'Required.' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: taskController,
                    decoration: const InputDecoration(
                      labelText: 'Emergency task',
                      prefixIcon: Icon(Icons.task_alt_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v?.trim().isEmpty ?? true) ? 'Required.' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: responsibilityController,
                    decoration: const InputDecoration(
                      labelText: 'Responsibility / role',
                      hintText: 'e.g. First aid lead',
                      prefixIcon: Icon(Icons.badge_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: availability,
                    decoration: const InputDecoration(
                      labelText: 'Availability',
                      prefixIcon: Icon(Icons.event_available_outlined),
                      border: OutlineInputBorder(),
                    ),
                    items: _availabilityOptions
                        .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setDialogState(() => availability = v);
                    },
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
              child: const Text('Assign'),
            ),
          ],
        ),
      ),
    );

    if (saved != true) return;
    setState(() {
      _assignments.add(
        _Assignment(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          volunteerName: volunteerController.text.trim(),
          taskTitle: taskController.text.trim(),
          responsibility: responsibilityController.text.trim(),
          availability: availability,
        ),
      );
    });
    await _saveAssignments();
  }

  Future<void> _cycleStatus(_Assignment assignment) async {
    final nextIdx = (_statuses.indexOf(assignment.status) + 1) % _statuses.length;
    setState(() {
      final idx = _assignments.indexWhere((a) => a.id == assignment.id);
      if (idx != -1) {
        _assignments[idx] = assignment.copyWith(status: _statuses[nextIdx]);
      }
    });
    await _saveAssignments();
  }

  Future<void> _deleteAssignment(_Assignment assignment) async {
    setState(() => _assignments.removeWhere((a) => a.id == assignment.id));
    await _saveAssignments();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Volunteer Assignments')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addAssignment,
        icon: const Icon(Icons.assignment_ind_rounded),
        label: const Text('Assign'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _assignments.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.assignment_ind_outlined, size: 42, color: colors.primary),
                            const SizedBox(height: 12),
                            Text('No assignments yet', style: textTheme.titleLarge),
                            const SizedBox(height: 6),
                            Text(
                              'Tap Assign to match a volunteer to an emergency task.',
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
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 90),
                  itemCount: _assignments.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final a = _assignments[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: colors.primary.withValues(alpha: 0.12),
                                  child: Icon(Icons.person_rounded, color: colors.primary),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(a.volunteerName, style: textTheme.titleMedium),
                                      Text(
                                        a.taskTitle,
                                        style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: 'Remove',
                                  onPressed: () => _deleteAssignment(a),
                                ),
                              ],
                            ),
                            if (a.responsibility.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                'Responsibility: ${a.responsibility}',
                                style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                              ),
                            ],
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Chip(
                                  avatar: const Icon(Icons.event_available_outlined, size: 16),
                                  label: Text(a.availability, style: const TextStyle(fontSize: 12)),
                                  visualDensity: VisualDensity.compact,
                                ),
                                const Spacer(),
                                ActionChip(
                                  label: Text(
                                    a.status,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: colors.primary,
                                    ),
                                  ),
                                  onPressed: () => _cycleStatus(a),
                                ),
                              ],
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
