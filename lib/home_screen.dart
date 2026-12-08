import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'bio.dart';
import 'cv_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final b = myBio;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [cs.primary.withOpacity(0.3), Colors.transparent],
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 200,
                      child: Image.asset(
                        b.photoAsset,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => Icon(Icons.coffee, size: 140, color: cs.primary),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(b.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    Text('${b.title} · Doha, Qatar', style: TextStyle(color: cs.primary)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CvScreen())),
                        icon: const Icon(Icons.description),
                        label: const Text('View CV'),
                        style: ElevatedButton.styleFrom(backgroundColor: cs.primary, foregroundColor: Colors.black),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          if (b.videoUrl != null && b.videoUrl!.isNotEmpty) {
                            await launchUrl(Uri.parse(b.videoUrl!), mode: LaunchMode.externalApplication);
                          }
                        },
                        icon: const Icon(Icons.play_circle_fill),
                        label: const Text('Video'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
