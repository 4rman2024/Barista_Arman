import 'package:flutter/material.dart';
import 'bio.dart';

class CvScreen extends StatelessWidget {
  const CvScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final b = myBio;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Arman Sarwar — CV')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(child: Text(b.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
          Center(child: Text(b.title, style: TextStyle(color: cs.primary, fontSize: 16))),
          Center(child: Text(b.location, style: const TextStyle(fontSize: 12, color: Colors.grey))),
          const SizedBox(height: 12),
          Center(
            child: Text('${b.email}  |  ${b.phone}', style: const TextStyle(fontSize: 12, color: Colors.blueAccent)),
          ),
          const SizedBox(height: 20),
          
          _title(context, 'Profile'),
          Text(b.about, style: const TextStyle(fontSize: 13, height: 1.4)),
          const SizedBox(height: 20),

          _title(context, 'Experience'),
          ...b.experience.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${e.role} — ${e.company}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    Text('${e.period} · ${e.location}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 6),
                    ...e.points.map((p) => Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('• ', style: TextStyle(color: Colors.amber)),
                              Expanded(child: Text(p, style: const TextStyle(fontSize: 12))),
                            ],
                          ),
                        )),
                  ],
                ),
              )),
          
          _title(context, 'Skills'),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: b.specialties.map((s) => Chip(label: Text(s, style: const TextStyle(fontSize: 11)), backgroundColor: cs.primary.withOpacity(0.15))).toList(),
          ),
          const SizedBox(height: 20),

          _title(context, 'Languages'),
          Text(b.languages.join(', '), style: const TextStyle(fontSize: 13)),
          
          const SizedBox(height: 20),
          _title(context, 'Education'),
          const Text('SSC (Secondary School Certificate)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const Text('Baderer Nessa High School, Bangladesh (2009 - 2014)', style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _title(BuildContext context, String t) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(t.toUpperCase(), style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: Theme.of(context).colorScheme.primary)),
      );
}
