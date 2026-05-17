import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();

  static final DbHelper getInstance = DbHelper._();

  Database? myDB;

  static const String DB_NAME = 'convo_contacts.db';
  static const String TABLE_CONTACT = 'contacts';
  static const String COLUMN_ID = 'id';
  static const String COLUMN_NAME = 'name';
  static const String COLUMN_PHONE = 'phone';
  static const String COLUMN_EMAIL = 'email';
  static const String COLUMN_COMPANY = 'company';
  static const String COLUMN_NOTES = 'notes';
  static const String COLUMN_IMAGE = 'imagePath';
  static const String COLUMN_IS_FAVORITE = 'isFavorite';
  static const String COLUMN_CREATED_AT = 'createdAt';

  Future<Database> getDB() async {
    myDB = myDB ?? await openDB();
    return myDB!;
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, DB_NAME);
    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''CREATE TABLE $TABLE_CONTACT(
            $COLUMN_ID TEXT PRIMARY KEY,
            $COLUMN_NAME TEXT,
            $COLUMN_PHONE TEXT,
            $COLUMN_EMAIL TEXT,
            $COLUMN_COMPANY TEXT,
            $COLUMN_NOTES TEXT,
            $COLUMN_IMAGE TEXT,
            $COLUMN_IS_FAVORITE INTEGER,
            $COLUMN_CREATED_AT TEXT
          )
        ''');
      },
    );
  }

  Future<bool> addContact({required Map<String, dynamic> data}) async {
    final db = await getDB();
    int rowsAffected = await db.insert(TABLE_CONTACT, data);
    return rowsAffected > 0;
  }

  Future<List<Map<String, dynamic>>> getAllContacts() async {
    final db = await getDB();
    List<Map<String, dynamic>> mData = await db.query(
      TABLE_CONTACT,
      orderBy: '$COLUMN_NAME ASC',
    );
    return mData;
  }

  Future<bool> updateContact({
    required Map<String, dynamic> data,
    required String id,
  }) async {
    final db = await getDB();
    int rowsAffected = await db.update(
      TABLE_CONTACT,
      data,
      where: '$COLUMN_ID = ?',
      whereArgs: [id],
    );
    return rowsAffected > 0;
  }

  Future<bool> deleteContact({required String id}) async {
    final db = await getDB();
    int rowsAffected = await db.delete(
      TABLE_CONTACT,
      where: '$COLUMN_ID = ?',
      whereArgs: [id],
    );
    return rowsAffected > 0;
  }
}
