import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_mng_prv/functions/data_model.dart';
import 'package:student_mng_prv/functions/db_functions.dart';
import 'package:student_mng_prv/screens/login_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  XFile? _image;
  final iPicker = ImagePicker();
  Future<void> getImage() async {
    final pickedImages = await iPicker.pickImage(source: ImageSource.gallery);

    setState(() {
      if (pickedImages != null) {
        _image = XFile(pickedImages.path);
      } else {
        ScaffoldMessenger.of(context).showSnackBar((const SnackBar(
          content: Text(
            'Photo Required',
            style: TextStyle(color: Colors.white24),
          ),
          backgroundColor: Colors.red,
        )));
      }
    });
  }

  Future<void> logout(ctx) async {
    final signout = await showDialog<bool?>(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(
                'Sign Out!',
                style: TextStyle(
                  color: Colors.red[900],
                  fontWeight: FontWeight.w900,
                ),
              ),
              content: const Text(
                'Are you sure?',
                style: TextStyle(
                  fontSize: 25,
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('No')),
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(true);
                    },
                    child: const Text('Yes'))
              ],
            ));
    if (signout == true) {
      final pref = await SharedPreferences.getInstance();
      await pref.clear();
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LoginPage()));
    }
  }

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final _namefield = TextEditingController();
  final _agefield = TextEditingController();
  final _classfield = TextEditingController();
  final _teacherfield = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: const Text(
          'Students info',
          style: TextStyle(
            color: Colors.black87,
            fontStyle: FontStyle.italic,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              logout(context);
            },
            label: const Text('Logout'),
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Align(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Container(
            width: 800,
            height: 900,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              border: Border.all(color: Colors.black),
              gradient: LinearGradient(
                colors: [
                  Colors.blue.shade200,
                  Colors.white,
                  Colors.blue.shade100,
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.all(10.0),
            child: SingleChildScrollView(
              child: Form(
                key: _formkey,
                child: Column(
                  children: [
                    const Text(
                      'Students Portal',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 30,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    GestureDetector(
                      onTap: () {
                        getImage();
                      },
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey[300],
                        backgroundImage: _image != null
                            ? FileImage(File(_image!.path))
                            : null,
                        child: _image == null
                            ? const Icon(
                                Icons.person,
                                size: 50,
                                color: Colors.white70,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    TextFormField(
                      controller: _namefield,
                      decoration: const InputDecoration(
                        label: Text('Name'),
                        hintText: 'Enter Name',
                        border: OutlineInputBorder(),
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
                    const SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      controller: _agefield,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        label: Text('Age'),
                        hintText: 'Enter Age',
                        border: OutlineInputBorder(),
                      ),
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
                    const SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      controller: _classfield,
                      decoration: const InputDecoration(
                        label: Text('Class'),
                        hintText: 'Enter Class',
                        border: OutlineInputBorder(),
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
                    const SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      controller: _teacherfield,
                      decoration: const InputDecoration(
                        label: Text('Teacher\'s Name'),
                        hintText: 'Enter Teachers Name',
                        border: OutlineInputBorder(),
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
                    const SizedBox(
                      height: 20,
                    ),
                    ElevatedButton.icon(
                      style: ButtonStyle(
                        backgroundColor:
                            WidgetStateProperty.all(Colors.green),
                      ),
                      onPressed: () {
                        pressOnAdd();
                      },
                      icon: const Icon(
                        Icons.add,
                        size: 25,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'Add',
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

  Future<void> pressOnAdd() async {
    if (_formkey.currentState!.validate()) {
      final image = _image?.path;
      final name = _namefield.text.trim();
      final age = _agefield.text.trim();
      // ignore: non_constant_identifier_names
      final Class = _classfield.text.trim();
      final teacher = _teacherfield.text.trim();

      final student = StudentModel(
        name: name,
        age: age,
        Class: Class,
        teacher: teacher,
        imagePath: image,
      );

      // ✅ Just this one line changed to Provider:
      Provider.of<StudentProvider>(context, listen: false)
          .addStudent(student);

      _namefield.clear();
      _agefield.clear();
      _classfield.clear();
      _teacherfield.clear();

      setState(() {
        _image = null;
      });
      Navigator.of(context).pop();
    }
  }
}
