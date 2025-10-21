import 'package:flutter/material.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final interpreter = await Interpreter.fromAsset('hushnow_model.tflite');
  print('✅ Model loaded successfully!');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('HushNow Test')),
        body: const Center(child: Text('Model is ready ✅')),
      ),
    );
  }
}
