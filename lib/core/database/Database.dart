// lib/data/db_helper.dart

import 'dart:io';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get instance async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  static Future<Database> _initDb() async {
    final dbDir = await getDatabasesPath();
    final path = join(dbDir, 'laws.db');

    // --- COPY DB FROM ASSETS IF NOT EXISTS ---
    final exists = await File(path).exists();
    if (!exists) {
      print("Copying preloaded DB from assets...");
      final data = await rootBundle.load('assets/database/laws.db');
      final bytes =
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);

      await File(path).create(recursive: true);
      await File(path).writeAsBytes(bytes, flush: true);
    }
    return await openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await _createBookmarkTable(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 3) {
          await db.rawUpdate('''
        UPDATE laws
        SET app_explanation = REPLACE(app_explanation, '🟢', '')
        WHERE app_explanation LIKE '%🟢%';
      ''');
        }
      },
      onOpen: (db) async {
        await _createBookmarkTable(db);
      },
    );


  }

  // Create bookmarks table if not present
  static Future<void> _createBookmarkTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS bookmarks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        section TEXT NOT NULL,
        category TEXT NOT NULL,
        UNIQUE(section, category)
      );
    ''');
  }
}
