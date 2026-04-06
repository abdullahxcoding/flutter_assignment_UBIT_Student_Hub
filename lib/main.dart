import 'package:flutter/material.dart';
import './screens/login_screen.dart';

void main() {
  runApp(const UBITStudentHub());
}

class UBITStudentHub extends StatelessWidget {
  const UBITStudentHub({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UBIT Student Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginScreen(),
    );
  }
}
