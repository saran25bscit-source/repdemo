import 'dart:convert';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/task_item.dart';

class ProgressDashboardScreen extends StatefulWidget {
  const ProgressDashboardScreen({super.key});

  @override
  State<ProgressDashboardScreen> createState() => _ProgressDashboardScreenState();
}

class _ProgressDashboardScreenState extends State<ProgressDashboardScreen> {
  int _completedTasks = 0;
  int _pendingTasks = 0;
  int _shiftCount = 0;
  int _volunteerCount = 0;
  int _checklistDone = 0;
  static const _checklistTotal = 15;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMetrics();
  }

  Future<void> _loadMetrics() async {
    final prefs = await SharedPreferences.getInstance();

    int completed = 0;
    int pending = 0;
    final tasksRaw = prefs.getString('shiftaid_tasks');
    if (tasksRaw != null && tasksRaw.isNotEmpty) {
      final decoded = jsonDecode(tasksRaw) as List<dynamic>;
      for (final e in decoded) {
        final t = TaskItem.fromJson(Map<String, dynamic>.from(e as Map));
        if (t.isCompleted) {
          completed++;
        } else {
          pending++;
        }
      }
    }

    int shifts = 0;
    final shiftsRaw = prefs.getString('shiftaid_shifts');
    if (shiftsRaw != null && shiftsRaw.isNotEmpty) {
      shifts = (jsonDecode(shiftsRaw) as List<dynamic>).length;
    }

    int volunteers = 0;
    final volRaw = prefs.getString('shiftaid_volunteers');
    if (volRaw != null && volRaw.isNotEmpty) {
      volunteers = (jsonDecode(volRaw) as List<dynamic>).length;
    }

    int checklistDone = 0;
    final checkRaw = prefs.getString('shiftaid_preparedness_checklist');
    if (checkRaw != null && checkRaw.isNotEmpty) {
      checklistDone = (jsonDecode(checkRaw) as List<dynamic>).length;
    }

    if (!mounted) return;
    setState(() {
      _completedTasks = completed;
      _pendingTasks = pending;
      _shiftCount = shifts;
      _volunteerCount = volunteers;
      _checklistDone = checklistDone;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final totalTasks = _completedTasks + _pendingTasks;
    final taskProgress = totalTasks == 0 ? 0.0 : _completedTasks / totalTasks;
    final checklistProgress = _checklistDone / _checklistTotal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Programs Tracking'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: _loadMetrics,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Summary Row
                Row(
                  children: [
                    Expanded(
                      child: _StatTile(
                        label: 'Completed',
                        value: '$_completedTasks',
                        icon: Icons.check_circle_rounded,
                        color: const Color(0xFF1565C0),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatTile(
                        label: 'Pending',
                        value: '$_pendingTasks',
                        icon: Icons.pending_actions_rounded,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Donut Chart Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Activity Breakdown', style: textTheme.titleLarge),
                        const SizedBox(height: 16),
                        Center(
                          child: SizedBox(
                            width: 160,
                            height: 160,
                            child: CustomPaint(
                              painter: _DonutChartPainter(
                                completed: _completedTasks,
                                pending: _pendingTasks,
                              ),
                              child: Center(
                                child: Text(
                                  '${(taskProgress * 100).round()}%',
                                  style: textTheme.headlineMedium?.copyWith(color: colors.primary),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            _LegendDot(color: Color(0xFF1565C0), label: 'Completed'),
                            SizedBox(width: 20),
                            _LegendDot(color: Color(0xFFCBD5E1), label: 'Pending'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Bar Chart Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Program Overview', style: textTheme.titleLarge),
                        const SizedBox(height: 16),
                        _BarRow(label: 'Volunteers', value: _volunteerCount, maxVal: _maxMetric()),
                        const SizedBox(height: 10),
                        _BarRow(label: 'Shifts', value: _shiftCount, maxVal: _maxMetric()),
                        const SizedBox(height: 10),
                        _BarRow(label: 'Done Tasks', value: _completedTasks, maxVal: _maxMetric()),
                        const SizedBox(height: 10),
                        _BarRow(label: 'Open Tasks', value: _pendingTasks, maxVal: _maxMetric()),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Progress Indicators
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Progress Indicators', style: textTheme.titleLarge),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Task Completion', style: textTheme.titleMedium),
                            Text('$_completedTasks / $totalTasks'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(value: taskProgress, minHeight: 10),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Emergency Kit Readiness', style: textTheme.titleMedium),
                            Text('$_checklistDone / $_checklistTotal'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: checklistProgress.clamp(0.0, 1.0),
                            minHeight: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  int _maxMetric() {
    final m = [_volunteerCount, _shiftCount, _completedTasks, _pendingTasks].reduce(math.max);
    return m == 0 ? 1 : m;
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: textTheme.titleLarge),
                Text(label, style: textTheme.bodyMedium?.copyWith(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _BarRow extends StatelessWidget {
  const _BarRow({
    required this.label,
    required this.value,
    required this.maxVal,
  });

  final String label;
  final int value;
  final int maxVal;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 90, child: Text(label, style: const TextStyle(fontSize: 13))),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: value / maxVal,
              minHeight: 12,
              backgroundColor: const Color(0xFFE2E8F0),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 28,
          child: Text(
            '$value',
            textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  _DonutChartPainter({required this.completed, required this.pending});

  final int completed;
  final int pending;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 12;
    const strokeWidth = 18.0;

    final trackPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    final total = completed + pending;
    if (total == 0 || completed == 0) return;

    final sweep = (completed / total) * 2 * math.pi;
    final progressPaint = Paint()
      ..color = const Color(0xFF1565C0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweep,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) =>
      oldDelegate.completed != completed || oldDelegate.pending != pending;
}
