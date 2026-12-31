import 'dart:convert';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/shift.dart';
import '../models/task_item.dart';
import '../models/volunteer.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  static const _dbName = 'shiftaid.db';
  static const _dbVersion = 1;

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    _db = await openDatabase(
      p.join(dbPath, _dbName),
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE volunteers (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            phone TEXT NOT NULL,
            skills TEXT NOT NULL,
            availability TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE tasks (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            description TEXT NOT NULL,
            deadline TEXT NOT NULL,
            priority TEXT NOT NULL,
            is_completed INTEGER NOT NULL DEFAULT 0
          )
        ''');
        await db.execute('''
          CREATE TABLE shifts (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            date TEXT NOT NULL,
            time TEXT NOT NULL,
            location TEXT NOT NULL,
            volunteers TEXT NOT NULL
          )
        ''');
      },
    );
    return _db!;
  }

  // ---- Volunteers CRUD ----

  Future<int> insertVolunteer(Volunteer volunteer) async {
    final db = await database;
    return db.insert(
      'volunteers',
      {
        'id': volunteer.id,
        'name': volunteer.name,
        'phone': volunteer.phone,
        'skills': jsonEncode(volunteer.skills),
        'availability': volunteer.availability,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Volunteer>> getVolunteers() async {
    final db = await database;
    final rows = await db.query('volunteers', orderBy: 'name ASC');
    return rows
        .map(
          (r) => Volunteer(
            id: r['id'] as String,
            name: r['name'] as String,
            phone: r['phone'] as String,
            skills: List<String>.from(jsonDecode(r['skills'] as String) as List),
            availability: r['availability'] as String,
          ),
        )
        .toList();
  }

  Future<int> updateVolunteer(Volunteer volunteer) async {
    final db = await database;
    return db.update(
      'volunteers',
      {
        'name': volunteer.name,
        'phone': volunteer.phone,
        'skills': jsonEncode(volunteer.skills),
        'availability': volunteer.availability,
      },
      where: 'id = ?',
      whereArgs: [volunteer.id],
    );
  }

  Future<int> deleteVolunteer(String id) async {
    final db = await database;
    return db.delete('volunteers', where: 'id = ?', whereArgs: [id]);
  }

  // ---- Tasks CRUD ----

  Future<int> insertTask(TaskItem task) async {
    final db = await database;
    return db.insert(
      'tasks',
      {
        'id': task.id,
        'title': task.title,
        'description': task.description,
        'deadline': task.deadline,
        'priority': task.priority,
        'is_completed': task.isCompleted ? 1 : 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<TaskItem>> getTasks() async {
    final db = await database;
    final rows = await db.query('tasks', orderBy: 'deadline ASC');
    return rows
        .map(
          (r) => TaskItem(
            id: r['id'] as String,
            title: r['title'] as String,
            description: r['description'] as String,
            deadline: r['deadline'] as String,
            priority: r['priority'] as String,
            isCompleted: (r['is_completed'] as int) == 1,
          ),
        )
        .toList();
  }

  Future<int> updateTask(TaskItem task) async {
    final db = await database;
    return db.update(
      'tasks',
      {
        'title': task.title,
        'description': task.description,
        'deadline': task.deadline,
        'priority': task.priority,
        'is_completed': task.isCompleted ? 1 : 0,
      },
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(String id) async {
    final db = await database;
    return db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  // ---- Shifts CRUD ----

  Future<int> insertShift(EmergencyShift shift) async {
    final db = await database;
    return db.insert(
      'shifts',
      {
        'id': shift.id,
        'title': shift.title,
        'date': shift.date,
        'time': shift.time,
        'location': shift.location,
        'volunteers': jsonEncode(shift.volunteers),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<EmergencyShift>> getShifts() async {
    final db = await database;
    final rows = await db.query('shifts', orderBy: 'date ASC, time ASC');
    return rows
        .map(
          (r) => EmergencyShift(
            id: r['id'] as String,
            title: r['title'] as String,
            date: r['date'] as String,
            time: r['time'] as String,
            location: r['location'] as String,
            volunteers: List<String>.from(jsonDecode(r['volunteers'] as String) as List),
          ),
        )
        .toList();
  }

  Future<int> updateShift(EmergencyShift shift) async {
    final db = await database;
    return db.update(
      'shifts',
      {
        'title': shift.title,
        'date': shift.date,
        'time': shift.time,
        'location': shift.location,
        'volunteers': jsonEncode(shift.volunteers),
      },
      where: 'id = ?',
      whereArgs: [shift.id],
    );
  }

  Future<int> deleteShift(String id) async {
    final db = await database;
    return db.delete('shifts', where: 'id = ?', whereArgs: [id]);
  }
}
