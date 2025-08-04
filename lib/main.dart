import 'package:flutter/material.dart';
import 'package:to_do_app/Homepage.dart';
void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //theme: ThemeData(primarySwatch: Colors.deepOrange),

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green[300]!, // ✅ Accepts any Color
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green[200],
          foregroundColor: Colors.purple, // for title and icons
        ),
      ),
      home: MyHomePage(),
    );
  }
}
