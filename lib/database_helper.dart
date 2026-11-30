import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _database;

  // LOGIC: open or create goals.db and create goals table
  Future<Database> initDatabase() async {
    if (_database != null) {
      return _database!;
    }

    String dbPath = await getDatabasesPath();
    String path = join(dbPath, 'goals.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE goals(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            subject TEXT,
            hours INTEGER,
            done INTEGER
          )
        ''');
      },
    );

    return _database!;
  }

  // LOGIC: insert a goal into SQLite and return its new id
  Future<int> insertGoal(Map goal) async {
    final db = await initDatabase();
    bool isDone = goal['done'] == true;

    int id = await db.insert('goals', {
      'subject': goal['subject'],
      'hours': goal['hours'],
      'done': isDone ? 1 : 0,
    });

    return id;
  }

  // LOGIC: load all saved goals from SQLite as a list of Maps
  Future<List> getGoals() async {
    final db = await initDatabase();
    final rows = await db.query('goals');

    var loadedGoals = [];
    for (var row in rows) {
      loadedGoals.add({
        'id': row['id'],
        'subject': row['subject'],
        'hours': row['hours'],
        'done': (row['done'] as int) == 1,
      });
    }

    return loadedGoals;
  }

  // LOGIC: update done value (1 or 0) for one goal by id
  Future<void> updateGoal(int id, bool done) async {
    final db = await initDatabase();
    await db.update(
      'goals',
      {'done': done ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // LOGIC: delete one goal from SQLite by id
  Future<void> deleteGoal(int id) async {
    final db = await initDatabase();
    await db.delete('goals', where: 'id = ?', whereArgs: [id]);
  }
}
