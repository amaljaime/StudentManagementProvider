import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:student_mng_prv/functions/data_model.dart';
import 'package:student_mng_prv/functions/db_functions.dart';

class EditPage extends StatefulWidget {
  final StudentModel student;

  const EditPage({super.key, required this.student});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final _nameEditcontroller = TextEditingController();
  final _ageEditcontroller = TextEditingController();
  final _classEditcontroller = TextEditingController();
  final _teacherEditController = TextEditingController();
  final GlobalKey<FormState> _fkey = GlobalKey<FormState>();
  String? updatedImage;

  @override
  void initState() {
    super.initState();
    _nameEditcontroller.text = widget.student.name;
    _ageEditcontroller.text = widget.student.age;
    _classEditcontroller.text = widget.student.Class;
    _teacherEditController.text = widget.student.teacher;
    updatedImage = widget.student.imagePath;
  }

  @override
  void dispose() {
    _nameEditcontroller.dispose();
    _ageEditcontroller.dispose();
    _classEditcontroller.dispose();
    _teacherEditController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: Text(
          'Edit Details',
          style: TextStyle(
              color: Colors.black87,
              fontStyle: FontStyle.italic,
              fontSize: 20,
              fontWeight: FontWeight.bold),
        ),
      ),
      body: Align(
        alignment: Alignment(0, 0),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Container(
            height: 600,
            width: 350,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: Colors.blue[100],
              border: Border.all(),
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(10),
              child: Form(
                key: _fkey,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        final pickedImage = await ImagePicker()
                            .pickImage(source: ImageSource.gallery);
                        if (pickedImage != null) {
                          setState(() {
                            updatedImage = pickedImage.path;
                          });
                        }
                      },
                      child: CircleAvatar(
                        backgroundImage: updatedImage != null
                            ? FileImage(File(updatedImage!))
                            : null,
                        radius: 40,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _nameEditcontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text('Name'),
                      ),
                      validator: (value) {
                        String pattern = r'^[A-Za-z\s]+$';
                        RegExp regex = RegExp(pattern);
                        if (value == null || value.isEmpty) {
                          return 'Name Required';
                        } else if (!regex.hasMatch(value)) {
                          return 'Name must only contain letters and spaces';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: _ageEditcontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text('Age'),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Age Required';
                        }
                        final number = num.tryParse(value);
                        if (number == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: _classEditcontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text('Class'),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Class Required';
                        }
                        final number = num.tryParse(value);
                        if (number == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: _teacherEditController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text('Teacher\'s Name'),
                      ),
                      validator: (value) {
                        String pattern = r'^[A-Za-z\s]+$';
                        RegExp regex = RegExp(pattern);
                        if (value == null || value.isEmpty) {
                          return 'Teacher\'s Name Required';
                        } else if (!regex.hasMatch(value)) {
                          return 'Name must only contain letters and spaces';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 50),
                    ElevatedButton.icon(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.green),
                      ),
                      onPressed: () {
                        _OnPress();
                      },
                      icon: const Icon(
                        Icons.done,
                        size: 25,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'Save',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _OnPress() async {
    if (_fkey.currentState!.validate()) {
      final name = _nameEditcontroller.text.trim();
      final age = _ageEditcontroller.text.trim();
      // ignore: non_constant_identifier_names
      final Class = _classEditcontroller.text.trim();
      final teach = _teacherEditController.text.trim();
      final imagePath = updatedImage;

      final updateStudents = StudentModel(
        id: widget.student.id,
        name: name,
        age: age,
        Class: Class,
        teacher: teach,
        imagePath: imagePath,
      );


      await Provider.of<StudentProvider>(context, listen: false)
          .updateDetails(updateStudents);

      _nameEditcontroller.clear();
      _ageEditcontroller.clear();
      _classEditcontroller.clear();
      _teacherEditController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Saved Successfully')),
      );

      Navigator.of(context).pop();
    }
  }
}
