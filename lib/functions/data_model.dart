class StudentModel{
  final int? id;
  final String name;
  final String age;
  // ignore: non_constant_identifier_names
  final String Class;
  final String teacher;
  final String? imagePath;
  

  // ignore: non_constant_identifier_names
  StudentModel({this.id,required this.name, required this.age,required this.Class,required this.teacher,this.imagePath}); 

  static StudentModel fromMap(Map<String, Object?>map){
  final    id =map['id']as int?;
   final name = map['name']as String? ??'';
   final age  = map['age']as String? ??'';
   // ignore: non_constant_identifier_names
   final Class= map['Class']as String? ??'';
  final teacher=map['teacher']as String? ??'';
  final imagePath=map['imagePath']as String? ??'';
  return StudentModel(id:id,name: name, age: age, Class: Class, teacher: teacher,imagePath: imagePath);
  }
}