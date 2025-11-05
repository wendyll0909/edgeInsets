import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EdgeInsets Demo',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Task2_Erosido'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: EdgeInsetsDemo(),
        ),
      ),
    );
  }
}

class EdgeInsetsDemo extends StatelessWidget {
  const EdgeInsetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. EdgeInsets.all
          _sectionTitle('1. EdgeInsets.all(20)'),
          _demoBox(
            padding: const EdgeInsets.all(20),
            color: Colors.redAccent,
            label: 'all(20)',
          ),

          const SizedBox(height: 24),

          // 2. EdgeInsets.only
          _sectionTitle('2. EdgeInsets.only(left: 30, top: 10, right: 5, bottom: 40)'),
          _demoBox(
            padding: const EdgeInsets.only(left: 30, top: 10, right: 5, bottom: 40),
            color: Colors.greenAccent,
            label: 'only',
          ),

          const SizedBox(height: 24),

          // 3. EdgeInsets.fromLTRB
          _sectionTitle('3. EdgeInsets.fromLTRB(10, 30, 20, 5)'),
          _demoBox(
            padding: const EdgeInsets.fromLTRB(10, 30, 20, 5),
            color: Colors.blueAccent,
            label: 'LTRB',
          ),

          const SizedBox(height: 24),

          // 4. EdgeInsets.symmetric
          _sectionTitle('4. EdgeInsets.symmetric(vertical: 25, horizontal: 40)'),
          _demoBox(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 40),
            color: Colors.orangeAccent,
            label: 'symmetric',
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _demoBox({
    required EdgeInsets padding,
    required Color color,
    required String label,
  }) {
    return Container(
      color: color.withOpacity(0.2),
      child: Padding(
        padding: padding,
        child: Container(
          height: 80,
          color: color,
          alignment: Alignment.center,
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}