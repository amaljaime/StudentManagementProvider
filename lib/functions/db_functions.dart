import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:student_mng_prv/functions/data_model.dart';

class StudentProvider with ChangeNotifier {
  List<StudentModel> studentList = [];
  StudentModel studentDetails =
      StudentModel(name: "dtgdr", age: "222", Class: "", teacher: "");

  late Database _db;
  late SharedPreferences pref;

  Future<void> initializeDatabase() async {
    pref = await SharedPreferences.getInstance();

    _db = await openDatabase(
      'student.db',
      version: 2,
      onCreate: (Database db, int version) async {
        await db.execute(
            'CREATE TABLE student(id INTEGER PRIMARY KEY, name TEXT, age TEXT, Class TEXT, teacher TEXT, imagePath TEXT)');
      },
      onUpgrade: (Database db, int oldVersion, int newVersion) async {
        if (oldVersion < newVersion) {
          await db.execute('ALTER TABLE student ADD COLUMN imagePath TEXT');
        }
      },
    );
       
    await getAllStudents();
  }

  Future<void> addStudent(StudentModel value) async {
    final id = await _db.rawInsert(
      'INSERT OR IGNORE INTO student(name, age, Class, teacher, imagePath) VALUES (?, ?, ?, ?, ?)',
      [value.name, value.age, value.Class, value.teacher, value.imagePath],
    );

    final newStudent = StudentModel(
      id: id,
      name: value.name,
      age: value.age,
      Class: value.Class,
      teacher: value.teacher,
      imagePath: value.imagePath,
    );

    studentList.add(newStudent);
    await getAllStudents();
  }

  Future<void> getAllStudents() async {
    final data = await _db.rawQuery('SELECT * FROM student');
    final students = data.map((e) => StudentModel.fromMap(e)).toList();

    studentList.clear();
    studentList.addAll(students);
    notifyListeners();
  }

  Future<void> deleteStudent(StudentModel value) async {
    await _db.rawDelete('DELETE FROM student WHERE id =?', [value.id]);
    await getAllStudents();
  }

  Future<void> updateDetails(StudentModel value) async {
    studentDetails = value;
    notifyListeners();

    await _db.rawUpdate(
      'UPDATE student SET name=?,age=?,Class=?,teacher=?,imagePath=? WHERE id=?',
      [
        value.name,
        value.age,
        value.Class,
        value.teacher,
        value.imagePath,
        value.id
      ],
    );
    await getAllStudents();
  }
}