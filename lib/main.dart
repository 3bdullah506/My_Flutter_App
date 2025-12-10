import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SharedPrefPage(),
    );
  }
}

class SharedPrefPage extends StatefulWidget {
  const SharedPrefPage({super.key});

  @override
  State<SharedPrefPage> createState() => _SharedPrefPageState();
}

class _SharedPrefPageState extends State<SharedPrefPage> {
  final _controller1 = TextEditingController();
  final _controller2 = TextEditingController();

  Future<void> _storeData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('TextField1', _controller1.text.trim());
    _controller1.clear();
  }

  Future<void> _getData() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString('TextField1') ?? "";
    _controller2.text = value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shared Preferences'),
        backgroundColor: Colors.grey[600],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller1,
              decoration: InputDecoration(
                labelText: 'الحقل الأول',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: _storeData,
              child: Text('تخزين'),
            ),
            SizedBox(height: 25),
            TextField(
              controller: _controller2,
              decoration: InputDecoration(
                labelText: 'الحقل الثاني',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: _getData,
              child: Text('جلب'),
            ),
          ],
        ),
      ),
    );
  }
}
