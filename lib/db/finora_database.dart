import 'package:myapp/models/finora.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class FinoraDatabase {
  FinoraDatabase._();

  static final FinoraDatabase instance = FinoraDatabase._();

  static Database? _db;

  Future<Database> get database async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final folder = await getDatabasesPath();
    final path = join(folder, 'finora.db');

    return openDatabase(
      path,
      version: 4,

      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE finora (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            subtitle TEXT NOT NULL,
            amount REAL NOT NULL,
            type TEXT NOT NULL,
            date TEXT NOT NULL
          )
        ''');
      },

      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 4) {
          await db.execute('''
    ALTER TABLE finora
    ADD COLUMN date TEXT NOT NULL
    DEFAULT '${DateTime.now().toIso8601String()}'
  ''');
        }
      },
    );
  }

  // INSERT TRANSACTION
  Future<int> insertFinora(Finora f) async {
    final db = await database;

    return await db.insert('finora', f.toMap()..remove('id'));
  }

  // GET ALL TRANSACTIONS
  Future<List<Finora>> getFinora() async {
    final db = await database;

    final rows = await db.query('finora', orderBy: 'id DESC');

    return rows.map((row) => Finora.fromMap(row)).toList();
  }

  // UPDATE TRANSACTION
  Future<int> updateFinora(Finora f) async {
    final db = await database;

    return await db.update(
      'finora',
      f.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [f.id],
    );
  }

  // DELETE TRANSACTION
  Future<int> deleteFinora(int id) async {
    final db = await database;

    return await db.delete('finora', where: 'id = ?', whereArgs: [id]);
  }
}
