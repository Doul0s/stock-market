import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static Database? _db;

  static Future<Database> get instance async => _db ??= await openDatabase(
        join(await getDatabasesPath(), 'stock_market.db'),
        version: 1,
        onCreate: (db, _) async {
          await db.execute('''CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            email TEXT UNIQUE NOT NULL,
            salt TEXT NOT NULL,
            hash TEXT NOT NULL,
            balance_cents INTEGER NOT NULL)''');
          await db.execute('''CREATE TABLE holdings(
            user_id INTEGER NOT NULL,
            symbol TEXT NOT NULL,
            qty INTEGER NOT NULL,
            PRIMARY KEY(user_id, symbol))''');
        },
      );
}