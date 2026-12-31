import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ChecklistCategory {
  const _ChecklistCategory({
    required this.title,
    required this.icon,
    required this.items,
  });

  final String title;
  final IconData icon;
  final List<String> items;
}

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  static const _storageKey = 'shiftaid_preparedness_checklist';

  static const _categories = [
    _ChecklistCategory(
      title: 'First Aid',
      icon: Icons.medical_services_outlined,
      items: [
        'Sterile bandages and adhesive tape',
        'Antiseptic wipes and ointment',
        'Prescription medicines (7-day supply)',
        'ORS packets and pain relievers',
        'Thermometer and scissors',
      ],
    ),
    _ChecklistCategory(
      title: 'Water & Food',
      icon: Icons.water_drop_outlined,
      items: [
        'Drinking water (3L per person per day)',
        'Water purification tablets or filter',
        'Non-perishable dry food and snacks',
        'Manual can opener and utensils',
      ],
    ),
    _ChecklistCategory(
      title: 'Essential Supplies',
      icon: Icons.backpack_outlined,
      items: [
        'Flashlight and extra batteries',
        'Charged power bank and phone cable',
        'Battery-powered emergency radio',
        'Whistle for signaling help',
        'Waterproof pouch with ID and documents',
        'Emergency cash and printed contact list',
      ],
    ),
  ];

  Set<String> _completed = {};
  bool _isLoading = true;

  int get _totalItems =>
      _categories.fold<int>(0, (sum, c) => sum + c.items.length);

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      _completed = Set<String>.from(jsonDecode(raw) as List<dynamic>);
    }
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  Future<void> _saveState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(_completed.toList()));
  }

  Future<void> _toggleItem(String item) async {
    setState(() {
      if (_completed.contains(item)) {
        _completed.remove(item);
      } else {
        _completed.add(item);
      }
    });
    await _saveState();
  }

  Future<void> _resetAll() async {
    setState(() => _completed.clear());
    await _saveState();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final doneCount = _completed.length;
    final total = _totalItems;
    final progress = total == 0 ? 0.0 : doneCount / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Preparedness Checklist'),
        actions: [
          if (doneCount > 0)
            TextButton(
              onPressed: _resetAll,
              child: const Text('Reset'),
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
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Readiness Progress', style: textTheme.titleMedium),
                            Text(
                              '$doneCount / $total packed',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: colors.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                for (final category in _categories) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            child: Row(
                              children: [
                                Icon(category.icon, color: colors.primary, size: 22),
                                const SizedBox(width: 8),
                                Text(category.title, style: textTheme.titleLarge),
                              ],
                            ),
                          ),
                          const Divider(),
                          for (final item in category.items)
                            CheckboxListTile(
                              value: _completed.contains(item),
                              onChanged: (_) => _toggleItem(item),
                              title: Text(
                                item,
                                style: textTheme.bodyMedium?.copyWith(
                                  decoration: _completed.contains(item)
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              controlAffinity: ListTileControlAffinity.leading,
                              dense: true,
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
    );
  }
}
