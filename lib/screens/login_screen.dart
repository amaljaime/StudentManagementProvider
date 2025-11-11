import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_mng_prv/main.dart';
import 'package:student_mng_prv/screens/students_list_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userName = TextEditingController();
  final _passWord = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  final List<Map<String, String>> userValid = [
    {'username': 'amal', 'password': '12345'},
    {'username': 'user', 'password': '12345'},
    {'username': '123', 'password': '123'}
  ];

  @override
  void dispose() {
    _userName.dispose();
    _passWord.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formkey.currentState!.validate()) {
      final username = _userName.text.trim();
      final password = _passWord.text.trim();

      final isValidUser = userValid.any((user) =>
          user['username'] == username && user['password'] == password);

      if (isValidUser) {
        final pref = await SharedPreferences.getInstance();
        await pref.setBool(saveKey, true);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Logged in Successfully',
            style: TextStyle(color: Colors.yellow),
          ),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ));

        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => Liststudents()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Invalid Entry',
            style: TextStyle(color: Color.fromARGB(255, 255, 0, 0)),
          ),
          backgroundColor: Color.fromARGB(255, 255, 255, 255),
        ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(30.0),
            child: Form(
              key: _formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Login',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 30,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _userName,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                      label: Text('User Name'),
                    ),
                    validator: (value) {
                      String pattern = r'^[A-Za-z\s]+$';
                      RegExp regex = RegExp(pattern);
                      if (value == null || value.isEmpty || value == regex) {
                        return 'This field is required ';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _passWord,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text('Pass Word'),
                      prefixIcon: Icon(Icons.key),
                    ),
                    obscureText: true,
                    validator: (value) {
                      String pattern = r'^[A-Za-z\s]+$';
                      RegExp regex = RegExp(pattern);
                      if (value == null || value.isEmpty || value == regex) {
                        return 'This field is required ';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                      onPressed: () {
                        _handleLogin();
                      },
                      child: Text(
                        'Submit',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 34, 0, 255),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
