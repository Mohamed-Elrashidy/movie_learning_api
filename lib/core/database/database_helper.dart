/// ****************** FILE INFO ******************
/// File Name: database_helper.dart
/// Purpose: Provides SQLite database operations for caching data
/// Author: Mohamed Elrashidy
/// Created At: 31/10/2025

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'movies.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE popular_movies (
            id INTEGER PRIMARY KEY,
            title TEXT,
            overview TEXT,
            posterPath TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertMovie(Map<String, dynamic> movie) async {
    final db = await database;
    await db.insert(
      'popular_movies',
      movie,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getMovies() async {
    final db = await database;
    return await db.query('popular_movies');
  }

  Future<void> clearMovies() async {
    final db = await database;
    await db.delete('popular_movies');
  }
}
