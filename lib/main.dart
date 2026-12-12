import 'package:flutter/material.dart';

void main() {
  runApp(const BadmintonApp());
}

class BadmintonApp extends StatelessWidget {
  const BadmintonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Badminton Trainer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Drills'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          _buildDrillCard('Footwork Ladder', 'Agility • 50 mins'),
          _buildDrillCard('Shadow Badminton', 'Agility • 45 mins'),
          _buildDrillCard('Wall Practice', 'With racket • 1 hour'),
		  _buildDrillCard('Footwork Cone', 'Agility • 45 mins'),
		  _buildDrillCard('Planks', 'Core and abs • 1 hr'),
		  _buildDrillCard('Crunches', 'Core and abs • 40 mins'),
		  _buildDrillCard('Push-ups', 'Upper body • 30 mins'),
		  _buildDrillCard('Skipping', 'Lower body • 30 mins'),
		  _buildDrillCard('Weights', 'Lower body • 30 mins'),
		  _buildDrillCard('Weights', 'Upper body • 30 mins'),
		  _buildDrillCard('Stepper', 'Lower body • 1 hr'),
		  _buildDrillCard('Running Agility', 'Agility • 1hr'),
		  _buildDrillCard('Standing Agility', 'Agility • 1hr'),
		  _buildDrillCard('Warmup', 'Warmup • 30 mins'),
		  _buildDrillCard('Cooldown', 'Cooldown • 30 mins'),
		  _buildDrillCard('Jumps', 'Lower body • 1hr'),
		  _buildDrillCard('Running', 'Lower body • 1hr'),
        ],
      ),
    );
  }

  Widget _buildDrillCard(String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.sports_tennis, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          // We will add navigation here later
        },
      ),
    );
  }
}