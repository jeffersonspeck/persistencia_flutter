import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

/// Exponha apenas a interface Database (sqflite).
typedef Database = sqflite.Database;

class DatabaseFactory {
  static Future<Database> create() async {
    if (kIsWeb) {
      // Web WASM/Service Worker (respeita sqlite3.wasm e sqflite_sw.js já presentes em /web)
      sqflite.databaseFactory = databaseFactoryFfiWeb;
      final db = await sqflite.openDatabase('app.db', version: 1, onCreate: _onCreate);
      return db;
    }
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      sqflite.databaseFactory = databaseFactoryFfi;
      final db = await sqflite.openDatabase('app.db', version: 1, onCreate: _onCreate);
      return db;
    }
    // Mobile (Android/iOS) padrão sqflite nativo
    final db = await sqflite.openDatabase(
      await sqflite.getDatabasesPath() + '/app.db',
      version: 1,
      onCreate: _onCreate,
    );
    return db;
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE pessoa (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        idade INTEGER NOT NULL
      );
    ''');
  }
}
