import 'package:flutter/material.dart';
import 'loading_dots_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Loading Dots Demo')),
        body: const Center(
          child: LoadingDots(
            dotSize: 20.0,
            dotColor: Colors.blue,
            animationDuration: Duration(milliseconds: 600),
          ),
        ),
      ),
    );
  }
}