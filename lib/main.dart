import 'package:flutter/material.dart';
import 'verification_service.dart';

// Secure Door Access Control starter for Flutter. Uses the FaceOnLive plugin on the device.
void main() => runApp(const CheckApp());

class CheckApp extends StatelessWidget {
  const CheckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secure Door Access Control',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const CheckPage(),
    );
  }
}

class CheckPage extends StatefulWidget {
  const CheckPage({super.key});

  @override
  State<CheckPage> createState() => _CheckPageState();
}

class _CheckPageState extends State<CheckPage> {
  final _service = VerificationService(useCase: 'secure-door-access-control');
  String _status = 'Starting...';

  @override
  void initState() {
    super.initState();
    _service.activate().then((msg) => setState(() => _status = msg));
  }

  Future<void> _start() async {
    setState(() => _status = 'Checking...');
    // Replace with the path of a photo from your capture screen.
    final msg = await _service.check('/path/to/probe.jpg');
    setState(() => _status = msg);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Secure Door Access Control')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_status, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: _start, child: const Text('Start check')),
          ],
        ),
      ),
    );
  }
}
