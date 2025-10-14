import 'package:flutter/material.dart';

void main() {
  runApp(MyApp()); // لا نستخدم const لتجنب مشكلة hot reload
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'عدادات أفقية',
      debugShowCheckedModeBanner: false,
      home: CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter1 = 0;
  int counter2 = 0;
  int counter3 = 0;

  void resetCounters() {
    setState(() {
      counter1 = 0;
      counter2 = 0;
      counter3 = 0;
    });
  }

  Widget buildCounterBox(String text, int counter, VoidCallback onIncrement, Color color) {
    return Container(
      width: 100,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, style: TextStyle(fontSize: 16)),
          SizedBox(height: 5),
          Text(
            '$counter',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          ElevatedButton(
            onPressed: onIncrement,
            child: Text('زيادة'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('أذكار'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // العدادات مرتبة أفقياً هنا
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildCounterBox('سبحان الله', counter1, () {
                setState(() {
                  counter1++;
                });
              }, Colors.blue[200]!),
              buildCounterBox('الحمد لله', counter2, () {
                setState(() {
                  counter2++;
                });
              }, Colors.green[200]!),
              buildCounterBox('الله أكبر', counter3, () {
                setState(() {
                  counter3++;
                });
              }, Colors.orange[200]!),
            ],
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: resetCounters,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: Text('تصفير جميع العدادات', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
