import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:student_mng_prv/main.dart';
import 'package:student_mng_prv/screens/login_screen.dart';
import 'package:student_mng_prv/screens/students_list_screen.dart';

class ScreenPlash extends StatefulWidget {
  const ScreenPlash({super.key});

  @override
  State<ScreenPlash> createState() => _ScreenPlashState();
}

class _ScreenPlashState extends State<ScreenPlash> {
  @override
  void initState() {
    super.initState();
    navigateAfterDelay();
  }

  Future<void> navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 3));
    await checkUserLogedIn();
  }


  Future<void> checkUserLogedIn() async {
    final pref= await SharedPreferences.getInstance();
    final userLoggedIn = pref.getBool(saveKey) ?? false;
    if (!mounted) return;
    if (userLoggedIn) {
      
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const Liststudents() ),
      );
    } else {
      
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'WELCOME',
          style: TextStyle(
            fontSize: 40,
          ),
        ),
      ),
    );
  }
}