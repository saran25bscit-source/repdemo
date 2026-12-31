import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class OfflineStorageService {
  OfflineStorageService._();
  static final OfflineStorageService instance = OfflineStorageService._();

  static const _snapshotKey = 'shiftaid_offline_snapshot';
  static const _lastSavedKey = 'shiftaid_offline_last_saved';

  static const _trackedKeys = [
    'shiftaid_volunteers',
    'shiftaid_shifts',
    'shiftaid_tasks',
    'shiftaid_assignments',
    'shiftaid_preparedness_checklist',
    'shiftaid_notifications_read',
  ];

  /// Creates a local JSON backup snapshot of all ShiftAid data stored on device.
  Future<String> createLocalBackup() async {
    final prefs = await SharedPreferences.getInstance();
    final backup = <String, dynamic>{};
    for (final key in _trackedKeys) {
      final raw = prefs.getString(key);
      if (raw != null && raw.isNotEmpty) {
        backup[key] = jsonDecode(raw);
      }
    }
    final timestamp = DateTime.now().toIso8601String();
    final payload = jsonEncode({
      'app': 'ShiftAid',
      'savedAt': timestamp,
      'data': backup,
    });
    await prefs.setString(_snapshotKey, payload);
    await prefs.setString(_lastSavedKey, timestamp);
    return timestamp;
  }

  /// Restores ShiftAid data from the last local offline snapshot.
  Future<bool> restoreLocalBackup() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_snapshotKey);
    if (raw == null || raw.isEmpty) return false;

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final data = decoded['data'] as Map<String, dynamic>?;
    if (data == null) return false;

    for (final entry in data.entries) {
      await prefs.setString(entry.key, jsonEncode(entry.value));
    }
    return true;
  }

  /// Returns the ISO timestamp of the last local backup, if any.
  Future<String?> getLastSavedTimestamp() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastSavedKey);
  }

  /// Returns item counts for each offline-stored dataset.
  Future<Map<String, int>> getStoredCounts() async {
    final prefs = await SharedPreferences.getInstance();
    final counts = <String, int>{};
    for (final key in _trackedKeys) {
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) {
        counts[key] = 0;
      } else {
        final decoded = jsonDecode(raw);
        counts[key] = decoded is List ? decoded.length : 1;
      }
    }
    return counts;
  }
}
