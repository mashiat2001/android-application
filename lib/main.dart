import 'package:flutter/material.dart';

void main() => runApp(const DistanceConverterApp());

class DistanceConverterApp extends StatelessWidget {
  const DistanceConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Distance Converter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ConverterScreen(),
    );
  }
}

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  bool _isKmToMiles = true;
  String _inputText = '';
  double _result = 0;

  void _convert() {
    final inputValue = double.tryParse(_inputText) ?? 0;
    setState(() {
      _result = _isKmToMiles ? inputValue * 0.621371 : inputValue * 1.60934;
    });
  }

  void _toggleConversion() {
    setState(() {
      _isKmToMiles = !_isKmToMiles;
      _convert();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Distance Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _isKmToMiles ? 'Km → Miles' : 'Miles → Km',
                      style: const TextStyle(fontSize: 18),
                    ),
                    IconButton(
                      icon: const Icon(Icons.swap_horiz),
                      onPressed: _toggleConversion,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_isKmToMiles ? 'Kilometers:' : 'Miles:'),
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        hintText: 'Enter value',
                      ),
                      onChanged: (value) {
                        setState(() {
                          _inputText = value;
                        });
                        _convert();
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text('Result:'),
                    Text(
                      _result.toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(_isKmToMiles ? 'Miles' : 'Kilometers'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
