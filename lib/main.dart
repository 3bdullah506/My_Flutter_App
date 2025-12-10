import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CvPage(),
    );
  }
}

class CvPage extends StatelessWidget {
  const CvPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECEFF1),
      appBar: AppBar(
        title: const Text(
          'CV',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E88E5),
        centerTitle: false,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          color: const Color(0xFF607D8B),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/me.jpg'),
              ),
              const SizedBox(height: 10),
              const Text(
                'Abdullah Altamimi',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              const Text(
                'devlper',
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Email', style: TextStyle(color: Colors.white)),
                  Text('aa772572aa@gmail.com',
                      style: TextStyle(color: Colors.white)),
                ],
              ),
              const SizedBox(height: 5),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Phone', style: TextStyle(color: Colors.white)),
                  Text('772572103', style: TextStyle(color: Colors.white)),
                ],
              ),
              
              const Divider(color: Color.fromARGB(255, 255, 255, 255)),
              //const SizedBox(height: 10),
              const Text(
                'Skills',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('- Play Football', style: TextStyle(color: Colors.white)),
                    Text('- Read Books', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              const Divider(color: Color.fromARGB(255, 255, 255, 255)),
              const Text(
                'Academic Qualifications',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
               const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('- General Secondary Education Certificate', style: TextStyle(color: Colors.white))
                  ],
                ),
              ),

              const Divider(color: Color.fromARGB(255, 255, 255, 255)),
              const Text(
                'Practical Qualifications',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
               const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('- Personal Skill Development', style: TextStyle(color: Colors.white)),
                    Text('- Personal Skill Development', style: TextStyle(color: Colors.white)) ,
                    Text('- Internship in the IT Department', style: TextStyle(color: Colors.white)) ,
                    Text('- Development Applications Websites', style: TextStyle(color: Colors.white)) ,



                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}