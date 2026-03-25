import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بصمة الوجه للموظفين',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('نظام بصمة الوجه')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              child: Text('تسجيل موظف جديد (إضافة 4 صور)'),
              style: ElevatedButton.styleFrom(minimumSize: Size(250, 50)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: Text('بصمة الوجه (مطابقة)'),
              style: ElevatedButton.styleFrom(minimumSize: Size(250, 50)),
            ),
          ],
        ),
      ),
    );
  }
}
