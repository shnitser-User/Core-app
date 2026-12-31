import 'package:flutter/material.dart';

void main() {
  runApp(const ShnitApp());
}

class ShnitApp extends StatelessWidget {
  const ShnitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SHNIT',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text('SHNIT'),
        ),
      ),
    );
  }
}
