import 'package:flutter/material.dart';
import 'bio.dart';

class CvScreen extends StatelessWidget {
  const CvScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final b = myBio;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Barista Arman — CV')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(child: Text(b.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          Center(child: Text(b.title, style: TextStyle(color: cs.primary))),
          const SizedBox(height: 20),
          const Text('ABOUT ME', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber)),
          const SizedBox(height: 8),
          Text(b.about),
        ],
      ),
    );
  }
}
