import 'package:flutter/material.dart';
import 'package:inspector/inspector.dart';

void main() => runApp(const ReproApp());

class ReproApp extends StatelessWidget {
  const ReproApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'inspector #26 repro',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      builder: (context, child) =>
          Inspector(isEnabled: true, child: child ?? const SizedBox.shrink()),
      home: const ReproPage(),
    );
  }
}

class ReproPage extends StatefulWidget {
  const ReproPage({super.key});

  @override
  State<ReproPage> createState() => _ReproPageState();
}

class _ReproPageState extends State<ReproPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('inspector #26 repro')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Activate the inspector (format_shapes icon),\n'
              'then tap any widget below.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Container(
              width: 160,
              height: 80,
              color: Colors.indigo.shade100,
              alignment: Alignment.center,
              child: const Text('Tap me'),
            ),
            const SizedBox(height: 16),
            const Icon(Icons.star, size: 64, color: Colors.amber),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () {}, child: const Text('Or me')),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
