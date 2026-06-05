// lib/database/database_helper.dart

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/skill.dart';
import '../models/user.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // =========================
  // GET DATABASE
  // =========================
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('skill_exchange.db');
    return _database!;
  }

  // =========================
  // INIT DB
  // =========================
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,

      onCreate: _createDB,

      // 🔥 IMPORTANT FOR FUTURE UPGRADES
      onUpgrade: _onUpgrade,
    );
  }

  // =========================
  // UPGRADE DB (SAFE)
  // =========================
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // future-proofing (you can add ALTER TABLE here later)
  }

  // =========================
  // CREATE TABLES
  // =========================
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE skills(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        category TEXT NOT NULL
      )
    ''');
  }

  // =========================
  // USER FUNCTIONS
  // =========================

  Future<int> registerUser(User user) async {
    final db = await instance.database;

    try {
      return await db.insert(
        'users',
        user.toMap(),
        conflictAlgorithm: ConflictAlgorithm.fail,
      );
    } catch (e) {
      throw Exception("User already exists or insert failed: $e");
    }
  }

  Future<User?> loginUser(String email, String password) async {
    final db = await instance.database;

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }

    return null;
  }

  Future<User?> getUserByEmail(String email) async {
    final db = await instance.database;

    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }

    return null;
  }

  Future<User?> getUserById(int id) async {
    final db = await instance.database;

    final result = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }

    return null;
  }

  Future<int> deleteUser(int id) async {
    final db = await instance.database;

    return await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // =========================
  // SKILL FUNCTIONS
  // =========================

  Future<int> insertSkill(Skill skill) async {
    final db = await instance.database;

    return await db.insert('skills', skill.toMap());
  }

  Future<List<Skill>> getSkills() async {
    final db = await instance.database;

    final result = await db.query(
      'skills',
      orderBy: 'id DESC',
    );

    return result.map((e) => Skill.fromMap(e)).toList();
  }

  Future<int> updateSkill(Skill skill) async {
    final db = await instance.database;

    if (skill.id == null) {
      throw Exception("Skill ID is null. Cannot update.");
    }

    return await db.update(
      'skills',
      skill.toMap(),
      where: 'id = ?',
      whereArgs: [skill.id],
    );
  }

  Future<int> deleteSkill(int id) async {
    final db = await instance.database;

    return await db.delete(
      'skills',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // =========================
  // CLOSE DB
  // =========================
  Future<void> close() async {
    final db = await instance.database;
    await db.close();
  }
}