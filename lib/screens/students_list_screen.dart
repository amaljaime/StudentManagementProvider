import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_mng_prv/functions/db_functions.dart';
import 'package:student_mng_prv/screens/details_screen.dart';
import 'package:student_mng_prv/screens/home_screen.dart';

class Liststudents extends StatefulWidget {
  const Liststudents({super.key});

  @override
  State<Liststudents> createState() => _ListstudentsState();
}

class _ListstudentsState extends State<Liststudents> {
  final _searchContent = TextEditingController();
  String _query = '';
  bool isGridview = false;

  void _filterStudents(String value) {
    setState(() {
      _query = value.trim().toLowerCase();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      bottomNavigationBar: SizedBox(
        width: MediaQuery.of(context).size.width * 100,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
          ),
          icon: Icon(Icons.add, color: Colors.white, size: 25),
          label: const Text(
            'Add',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: const Text(
          'Students',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
      body: SafeArea(
        child: Consumer<StudentProvider>(
          builder: (context, provider, _) {
            final students = _query.isEmpty
                ? provider.studentList
                : provider.studentList
                    .where((student) =>
                        student.name.toLowerCase().contains(_query))
                    .toList();

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 45,
                          child: TextField(
                            controller: _searchContent,
                            onChanged: _filterStudents,
                            decoration: const InputDecoration(
                              labelText: 'Search',
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black38,
                              ),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(40)),
                                gapPadding: 2,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: () {
                          _filterStudents(_searchContent.text);
                        },
                        child: const Text(
                          'Search',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        isGridview = !isGridview;
                      });
                    },
                    icon: Icon(isGridview ? Icons.list : Icons.grid_on),
                  ),
                ),
                Expanded(
                  child: students.isEmpty
                      ? Center(child: Text("No students found."))
                      : isGridview
                          ? GridView.builder(
                              padding: const EdgeInsets.all(8),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              itemCount: students.length,
                              itemBuilder: (context, index) {
                                final data = students[index];
                                return Card(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CircleAvatar(
                                        backgroundImage: data.imagePath != null
                                            ? FileImage(File(data.imagePath!))
                                            : null,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        data.name,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.2,
                                        ),
                                      ),
                                      OutlinedButton(
                                        onPressed: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  DetailsPage(student: data),
                                            ),
                                          );
                                        },
                                        child: Icon(Icons.list),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            )
                          : ListView.separated(
                              itemBuilder: (context, index) {
                                final data = students[index];
                                return ListTile(
                                  leading: CircleAvatar(
                                    backgroundImage: data.imagePath != null
                                        ? FileImage(File(data.imagePath!))
                                        : null,
                                    radius: 30,
                                  ),
                                  title: Text(
                                    data.name,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                  trailing: OutlinedButton(
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              DetailsPage(student: data),
                                        ),
                                      );
                                    },
                                    child: Icon(Icons.list),
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  const Divider(),
                              itemCount: students.length,
                            ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
