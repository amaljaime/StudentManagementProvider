

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_mng_prv/functions/db_functions.dart';
import 'package:student_mng_prv/screens/splash_screen.dart';

const saveKey = 'UserLoggedIn';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StudentProvider()..initializeDatabase(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ScreenPlash(),
      ),
    );
  }
}
