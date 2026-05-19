import 'package:flutter/material.dart';

void main() {
  runApp(const DeveloperProfileApp());
}

class DeveloperProfileApp extends StatelessWidget {
  const DeveloperProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Developer Profile',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DeveloperProfilePage(),
    );
  }
}

class DeveloperProfilePage extends StatelessWidget {
  const DeveloperProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Profile Header
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      child: Text("MH", style: TextStyle(fontSize: 20)),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Your Name",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text("CSE · 63rd Batch",
                            style: TextStyle(color: Colors.grey)),
                        Row(
                          children: [
                            Icon(Icons.location_on, size: 16, color: Colors.red),
                            SizedBox(width: 4),
                            Text("Sylhet, Bangladesh",
                                style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Stats Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _StatItem(label: "Posts", value: "12"),
                    _StatItem(label: "Followers", value: "340"),
                    _StatItem(label: "Following", value: "98"),
                  ],
                ),
                const SizedBox(height: 20),

                // Skills Tags
                Wrap(
                  spacing: 8,
                  children: const [
                    _SkillTag("Flutter", Colors.blue),
                    _SkillTag("Dart", Colors.orange),
                    _SkillTag("UI/UX", Colors.purple),
                    _SkillTag("Git", Colors.green),
                    _SkillTag("Firebase", Colors.red),
                  ],
                ),
                const SizedBox(height: 20),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text("Follow"),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text("Message"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable Stat Item Widget
class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

// Reusable Skill Tag Widget
class _SkillTag extends StatelessWidget {
  final String text;
  final Color color;

  const _SkillTag(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text, style: const TextStyle(color: Colors.white)),
      backgroundColor: color,
    );
  }
}
