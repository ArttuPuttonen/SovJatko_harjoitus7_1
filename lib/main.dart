import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monimutkainen layout',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Monimutkainen layout'),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Row with 3 images
              Row(
                children: [
                  Expanded(
                    child: Image.network('https://picsum.photos/150/100', height: 100, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Image.network('https://picsum.photos/150/100', height: 100, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Image.network('https://picsum.photos/150/100', height: 100, fit: BoxFit.cover),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Row 1: button, button, empty, button
              Row(
                children: [
                  _buildButton(),
                  const SizedBox(width: 10),
                  _buildButton(),
                  const SizedBox(width: 10),
                  Expanded(child: SizedBox()), // Empty space
                  const SizedBox(width: 10),
                  _buildButton(),
                ],
              ),
              const SizedBox(height: 10),
              // Row 2: button, button, empty, button
              Row(
                children: [
                  _buildButton(),
                  const SizedBox(width: 10),
                  _buildButton(),
                  const SizedBox(width: 10),
                  Expanded(child: SizedBox()), // Empty space
                  const SizedBox(width: 10),
                  _buildButton(),
                ],
              ),
              const SizedBox(height: 10),
              // Row 3: button, blue, blue, button
              Row(
                children: [
                  _buildButton(),
                  const SizedBox(width: 10),
                  _buildButton(isHighlighted: true),
                  const SizedBox(width: 10),
                  _buildButton(isHighlighted: true),
                  const SizedBox(width: 10),
                  _buildButton(),
                ],
              ),
              const SizedBox(height: 10),
              // Row 4: button, button, empty, button
              Row(
                children: [
                  _buildButton(),
                  const SizedBox(width: 10),
                  _buildButton(),
                  const SizedBox(width: 10),
                  Expanded(child: SizedBox()), // Empty space
                  const SizedBox(width: 10),
                  _buildButton(),
                ],
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildButton({bool isHighlighted = false}) {
    return Expanded(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: Text(
            'This is complex layout',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isHighlighted ? Colors.blue : Colors.black,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
