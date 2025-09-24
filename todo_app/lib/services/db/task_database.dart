import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class TaskDatabase {
  static Database? database;

  static Future<Database> getDatabase() async {
    if (database == null) {
      var location = await getDatabasesPath();
      var dbName = join(location, "task.db");
      database = await openDatabase(
        dbName,
        version: 1,
        onCreate: (db, version) async {
          await db.execute(
              "CREATE TABLE toDoTask(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, description TEXT, status TEXT)"
          );
        },
      );
    }
    return database!;
  }

  //insert
  static Future<int?> insertTask(Map<String, dynamic> task) async {
   await getDatabase();
   return await database?.insert("toDoTask", task);
  }

  //getTask
  static Future<List<Map<String,dynamic>>?>getTask() async {
    await getDatabase();
    return await database?.query("toDoTask");
  }

  //Update task
  static Future<int?>updateTask(int id, Map<String, Object?> newData) async {
    await getDatabase();
    return database?.update("toDoTask", newData,where: "id=?",whereArgs: [id]);
  }

  //delete task
  static Future<int?> deleteTask(int id) async {
    await getDatabase();
    return database?.delete("toDoTask",where: "id=?",whereArgs: [id]);
  }

  //check task status
    static Future<List<Map<String, Object?>>?> statusCompleted() async {
      await getDatabase();
      return database?.query("toDoTask",whereArgs: ["completed"],where: "status=?");
    }

    static Future<List<Map<String, Object?>>?> statusPending() async {
      await getDatabase();
      return database?.query("toDoTask",where: "status=?",whereArgs: ["pending"]);
    }
}