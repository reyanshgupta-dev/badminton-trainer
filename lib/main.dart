import 'dart:async';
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
          _buildDrillCard(context, 'Footwork Ladder', 'Agility • 50 mins'),
          _buildDrillCard(context, 'Shadow Badminton', 'Agility • 45 mins'),
          _buildDrillCard(context, 'Wall Practice', 'With racket • 1 hour'),
          _buildDrillCard(context, 'Footwork Cone', 'Agility • 45 mins'),
          _buildDrillCard(context, 'Planks', 'Core and abs • 1 hr'),
          _buildDrillCard(context, 'Crunches', 'Core and abs • 40 mins'),
          _buildDrillCard(context, 'Push-ups', 'Upper body • 30 mins'),
          _buildDrillCard(context, 'Skipping', 'Lower body • 30 mins'),
          _buildDrillCard(context, 'Weights', 'Lower body • 30 mins'),
          _buildDrillCard(context, 'Weights', 'Upper body • 30 mins'),
          _buildDrillCard(context, 'Stepper', 'Lower body • 1 hr'),
          _buildDrillCard(context, 'Running Agility', 'Agility • 1hr'),
          _buildDrillCard(context, 'Standing Agility', 'Agility • 1hr'),
          _buildDrillCard(context, 'Warmup', 'Warmup • 30 mins'),
          _buildDrillCard(context, 'Cooldown', 'Cooldown • 30 mins'),
          _buildDrillCard(context, 'Jumps', 'Lower body • 1hr'),
          _buildDrillCard(context, 'Running', 'Lower body • 1hr'),
        ],
      ),
    );
  }

 Widget _buildDrillCard(BuildContext context, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.sports_tennis, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DrillScreen(title: title, subtitle: subtitle),
            ),
          );
        },
      ),
    );
  }
}

class DrillScreen extends StatefulWidget {
  final String title;
  final String subtitle;

  const DrillScreen({super.key, required this.title, required this.subtitle});

  @override
  State<DrillScreen> createState() => _DrillScreenState();
}

class _DrillScreenState extends State<DrillScreen> {
  // --- TIMER SETTINGS ---
  int _workSeconds = 30; // Change this later to match the actual exercise
  int _restSeconds = 15; // Time to rest between sets
  
  int _timeLeft = 30;
  bool _isWorking = true;
  bool _isPaused = true;  // It starts paused until they hit play
    Timer? _timer;
	  @override
  void initState() {
    super.initState();
    // This runs the _tick function every 1000 milliseconds (1 second)
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel(); // Stops the timer if they leave the screen
    super.dispose();
  }

  // --- THE TIMER LOGIC ---
  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
    });
  }

  void _resetTimer() {
    setState(() {
      _isPaused = true;
      _isWorking = true;
      _timeLeft = _workSeconds;
    });
  }

  // This function runs every 1 second
  void _tick() {
    if (_isPaused) return;

    setState(() {
      if (_timeLeft > 1) {
        _timeLeft--;
      } else {
        // Time is up! Switch between Work and Rest
        if (_isWorking) {
          // Switch to REST
          _isWorking = false;
          _timeLeft = _restSeconds;
          // TODO: Add audio callout for "Rest" here later
        } else {
          // Switch to WORK
          _isWorking = true;
          _timeLeft = _workSeconds;
          // TODO: Add audio callout for "Start" here later
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // This keeps the timer ticking every second
    // (We use a widget timer to trigger the _tick function)
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 2D Image Placeholder
            Container(
              height: 200,
              width: 300,
              color: Colors.grey[300],
              child: const Center(
                child: Text('2D Image Will Go Here', style: TextStyle(color: Colors.grey)),
              ),
            ),
            const SizedBox(height: 20),
            
            // WORK or REST indicator
            Text(
              _isWorking ? 'WORK' : 'REST',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: _isWorking ? Colors.red : Colors.blue,
              ),
            ),

            // Big Countdown Timer
            Text(
              '00:${_timeLeft.toString().padLeft(2, '0')}',
              style: const TextStyle(fontSize: 90, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 20),

            // Play / Pause Button
            IconButton(
              iconSize: 60,
              icon: Icon(_isPaused ? Icons.play_circle_fill : Icons.pause_circle_filled, color: Colors.teal),
              onPressed: _togglePause,
            ),
            
            // Reset Button
            TextButton(
              onPressed: _resetTimer,
              child: const Text('Reset', style: TextStyle(color: Colors.grey)),
            )
          ],
        ),
      ),
    );
  }
}