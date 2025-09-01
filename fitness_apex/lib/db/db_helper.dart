import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/fitness.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'fitness.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE fitness (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT NOT NULL,
            steps INTEGER NOT NULL,
            workoutMinutes INTEGER NOT NULL,
            calories INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertFitness(Fitness f) async {
    final db = await database;
    return await db.insert('fitness', f.toMap());
  }

  Future<List<Fitness>> getAllFitness() async {
    final db = await database;
    final maps = await db.query('fitness', orderBy: 'date DESC');
    return maps.map((m) => Fitness.fromMap(m)).toList();
  }

  Future<List<Fitness>> getFitnessByDate(String date) async {
    final db = await database;
    final maps = await db.query('fitness', where: 'date = ?', whereArgs: [date]);
    return maps.map((m) => Fitness.fromMap(m)).toList();
  }

  Future<void> deleteFitness(int id) async {
    final db = await database;
    await db.delete('fitness', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> updateFitness(Fitness f) async {
    final db = await database;
    await db.update('fitness', f.toMap(), where: 'id = ?', whereArgs: [f.id]);
  }

  // get totals for last N days (map date -> sums)
  Future<Map<String, Map<String,int>>> getTotalsForLastDays(int days) async {
    final db = await database;
    final now = DateTime.now();
    final List<String> dates = List.generate(days, (i) {
      final d = now.subtract(Duration(days: i));
      return d.toIso8601String().split('T')[0];
    }).reversed.toList(); // oldest -> newest

    Map<String, Map<String,int>> result = {};
    for (final date in dates) {
      final rows = await db.query('fitness', where: 'date = ?', whereArgs: [date]);
      int steps = 0, workout = 0, calories = 0;
      for (final r in rows) {
        steps += (r['steps'] as int);
        workout += (r['workoutMinutes'] as int);
        calories += (r['calories'] as int);
      }
      result[date] = {'steps': steps, 'workout': workout, 'calories': calories};
    }
    return result;
  }
}
