import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'product.dart';

class DatabaseHelper {
  static Database? _database;
  static DatabaseHelper instance = DatabaseHelper._privateConstructor();

  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, "products_update.db");
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        String sql =
            "CREATE TABLE products(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT UNIQUE, quantity INTEGER, price REAL)";
        await db.execute(sql);
        // Insert sample data
        await db.insert('products', {
          'name': 'Laptop',
          'quantity': 10,
          'price': 50000.0,
        });
        await db.insert('products', {
          'name': 'Mouse',
          'quantity': 3,
          'price': 500.0,
        });
        await db.insert('products', {
          'name': 'Keyboard',
          'quantity': 7,
          'price': 2000.0,
        });
        await db.insert('products', {
          'name': 'Monitor',
          'quantity': 4,
          'price': 15000.0,
        });
        await db.insert('products', {
          'name': 'USB Cable',
          'quantity': 2,
          'price': 200.0,
        });
        await db.insert('products', {
          'name': 'Headphones',
          'quantity': 8,
          'price': 3000.0,
        });
        await db.insert('products', {
          'name': 'Webcam',
          'quantity': 5,
          'price': 2500.0,
        });
        await db.insert('products', {
          'name': 'Microphone',
          'quantity': 1,
          'price': 5000.0,
        });
        await db.insert('products', {
          'name': 'SSD',
          'quantity': 6,
          'price': 8000.0,
        });
        await db.insert('products', {
          'name': 'RAM',
          'quantity': 9,
          'price': 12000.0,
        });
      },
    );
    return _database!;
  }

  Future<Product?> searchProductByName(String name) async {
    Database db = await instance.database;
    final records =
        await db.query("products", where: "name = ?", whereArgs: [name]);
    if (records.isEmpty) {
      return null;
    }
    return Product.fromMap(records.first);
  }

  Future<void> updateProduct(int id, int quantity, double price) async {
    Database db = await instance.database;
    await db.update(
      "products",
      {'quantity': quantity, 'price': price},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<List<Product>> getAllProducts() async {
    Database db = await instance.database;
    final records = await db.query("products");
    return records.map((record) => Product.fromMap(record)).toList();
  }
}
