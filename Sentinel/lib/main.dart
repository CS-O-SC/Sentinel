import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sentinel',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Sentinel'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _totalMinutes = 0;
  final TextEditingController _manualInputController = TextEditingController();

  void _addTime(int minutes) {
    setState(() {
      _totalMinutes += minutes;
    });
  }

  void _submitManualInput() {
    final int? value = int.tryParse(_manualInputController.text);
    if (value != null) {
      _addTime(value);
      _manualInputController.clear();
    }
  }

  String _formatDuration() {
    final int hours = _totalMinutes ~/ 60;
    final int minutes = _totalMinutes % 60;
    return '${hours}h ${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Total Time Logged:',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              _formatDuration(),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _manualInputController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter time in minutes',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _submitManualInput,
              child: const Text('Add Manual Time'),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _addTime(10),
                  child: const Text('+10m'),
                ),
                ElevatedButton(
                  onPressed: () => _addTime(45),
                  child: const Text('+45m'),
                ),
                ElevatedButton(
                  onPressed: () => _addTime(120),
                  child: const Text('+2h'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
