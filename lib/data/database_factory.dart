import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart' as sqflite_ffi;
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart' as sqflite_web;

class AppDatabaseFactory {
  static const String _dbName = 'meu_banco.db';
  static const String _table = 'pessoas';

  static sqflite_ffi.Database? _db;

  static Future<sqflite_ffi.Database> get database async {
    if (_db != null) {
      return _db!;
    }
    _db = await _initDB();
    return _db!;
  }

  static Future<sqflite_ffi.Database> _initDB() async {
    Future<void> onCreate(sqflite_ffi.Database db, int version) async {
      await db.execute('''
        CREATE TABLE $_table(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nome TEXT NOT NULL,
          idade INTEGER NOT NULL
        )
      ''');
    }

    if (kIsWeb) {
      final databaseFactory = sqflite_web.databaseFactoryFfiWeb;
      return await databaseFactory.openDatabase(
        _dbName,
        options: sqflite_ffi.OpenDatabaseOptions(
          version: 1,
          onCreate: onCreate,
        ),
      );
    } else {
      sqflite_ffi.sqfliteFfiInit();
      final databaseFactory = sqflite_ffi.databaseFactoryFfi;
      final dbDir = await sqflite_ffi.getDatabasesPath();
      final path = p.join(dbDir, _dbName);
      return await databaseFactory.openDatabase(
        path,
        options: sqflite_ffi.OpenDatabaseOptions(
        version: 1,
        onCreate: onCreate,),
      );
    }
  }
}