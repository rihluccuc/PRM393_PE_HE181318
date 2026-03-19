import 'package:prm393_pe/models/cart.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async{
    if(_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async{
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'items.db');

    return await openDatabase(
      path,
      version: 7,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE items (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          price REAL NOT NULL,
          quantity INTEGER NOT NULL,
          discount REAL NOT NULL,
          image TEXT NOT NULL
        )
        '''
        );
      },
        onUpgrade: (db, oldVersion, newVersion) async {
          await db.execute("DROP TABLE IF EXISTS items");

          await db.execute('''
    CREATE TABLE items (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      price REAL NOT NULL,
      quantity INTEGER NOT NULL,
      discount REAL NOT NULL,
      image TEXT NOT NULL
    )
  ''');
          await db.insert('items', {
            'name': 'Iphone 15',
            'price': 999,
            'quantity': 10,
            'discount': 0.5,
            'image': 'assets/img/iphone15.jpg'
          });
          await db.insert('items', {
            'name': 'Iphone 15 pro',
            'price': 999,
            'quantity': 10,
            'discount': 0.3,
            'image': 'assets/img/iphone15.jpg'
          });
          await db.insert('items', {
            'name': 'Iphone 15 pro max',
            'price': 999,
            'quantity': 10,
            'discount': 0.3,
            'image': 'assets/img/iphone15.jpg'
          });
          await db.insert('items', {
            'name': 'Iphone 15 mini',
            'price': 999,
            'quantity': 10,
            'discount': 0.3,
            'image': 'assets/img/iphone15.jpg'
          });
        }
    );
  }

  Future<int> insertItem(CartItem item) async {
    final db = await database;
    return await db.insert('items', item.toMap());
  }

  Future<List<CartItem>> getItems() async {
    final db = await database;
    final maps = await db.query('items');

    print("DB DATA: $maps");

    return maps.map((e) => CartItem.fromMap(e)).toList();
  }

  Future<int> updateItem(CartItem item) async {
    final db = await database;

    return await db.update(
      'items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteItem(int id) async {
    final db = await database;
    return await db.delete(
      'items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}