
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_mng_prv/functions/data_model.dart';
import 'package:student_mng_prv/functions/db_functions.dart';
import 'package:student_mng_prv/screens/edit_screen.dart';

class DetailsPage extends StatefulWidget {
  final StudentModel student;

  const DetailsPage({super.key, required this.student});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  void initState() {
    super.initState();
    Provider.of<StudentProvider>(context, listen: false)
        .updateDetails(widget.student);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: Text('Student Details',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                fontStyle: FontStyle.italic)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Container(
            height: 600,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              border: Border.all(),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Consumer<StudentProvider>(
              builder: (context, provider, _) {
                final updated = provider.studentDetails;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundImage: updated.imagePath != null
                          ? FileImage(File(updated.imagePath!))
                          : null,
                      radius: 60,
                    ),
                    Text(
                      updated.name,
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Age: ${updated.age}',
                      style: TextStyle(
                          fontSize: 20,
                          color: Colors.black45,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Class: ${updated.Class}',
                      style: TextStyle(
                          fontSize: 20,
                          color: Colors.black45,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Teacher: ${updated.teacher}',
                      style: TextStyle(
                          fontSize: 20,
                          color: Colors.black45,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    OutlinedButton(
                        onPressed: () async {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => EditPage(
                                    student: widget.student,
                                  )));
                          await Provider.of<StudentProvider>(context,
                                  listen: false)
                              .updateDetails(widget.student);
                        },
                        child: Text('Edit',
                            style: TextStyle(
                                color: Colors.black87,
                                fontSize: 15,
                                fontWeight: FontWeight.bold))),
                    ElevatedButton.icon(
                        onPressed: () async {
                          await showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text(
                                'Delete',
                                style: TextStyle(
                                  color: Colors.black,
                                ),
                              ),
                              content: Text('Are you sure?'),
                              actions: [
                                TextButton(
                                    onPressed: () async {
                                      await Provider.of<StudentProvider>(
                                              context,
                                              listen: false)
                                          .deleteStudent(widget.student);
                                      Navigator.of(context).pop();
                                      Navigator.of(context).pop();
                                    },
                                    child: Text('Yes')),
                                TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text('No'))
                              ],
                            ),
                          );
                        },
                        style: ButtonStyle(
                            backgroundColor:
                                WidgetStateProperty.all(Colors.red[200])),
                        label: Text('Delete',
                            style: TextStyle(
                                color: Colors.black87,
                                fontSize: 15,
                                fontWeight: FontWeight.bold))),
                    OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Icon(Icons.arrow_back))
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
