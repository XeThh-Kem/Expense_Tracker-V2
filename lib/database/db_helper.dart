import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
class DbHelper {
  static Database? _database;
  static Future<Database> get database async{
    if(_database != null) return _database!;
    _database = await initDb();
    return _database!;
  }
  static Future<Database> initDb() async{
    String dbPath = await getDatabasesPath();
    final path = join(dbPath , "expense.db");
    return await openDatabase (
      path,
      version: 1 ,
      onCreate: (db , version) {
        return db.execute('''
          CREATE TABLE expenses (
          id integer primary key autoincrement,
          title text,
          amount real,
          category text
          )
        ''');
      }
    );
  }
}
