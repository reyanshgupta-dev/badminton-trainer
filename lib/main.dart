import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter_tts/flutter_tts.dart';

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
          // Time is in seconds (Minutes * 60)
          _buildDrillCard(context, 'Footwork Ladder', 'Agility', 50 * 60),
          _buildDrillCard(context, 'Shadow Badminton', 'Agility', 45 * 60),
          _buildDrillCard(context, 'Wall Practice', 'With racket', 60 * 60),
          _buildDrillCard(context, 'Footwork Cone', 'Agility', 45 * 60),
          _buildDrillCard(context, 'Planks', 'Core and abs', 60 * 60),
          _buildDrillCard(context, 'Crunches', 'Core and abs', 40 * 60),
          _buildDrillCard(context, 'Push-ups', 'Upper body', 30 * 60),
          _buildDrillCard(context, 'Skipping', 'Lower body', 30 * 60),
          _buildDrillCard(context, 'Weights', 'Lower body', 30 * 60),
          _buildDrillCard(context, 'Weights', 'Upper body', 30 * 60),
          _buildDrillCard(context, 'Stepper', 'Lower body', 60 * 60),
          _buildDrillCard(context, 'Running Agility', 'Agility', 60 * 60),
          _buildDrillCard(context, 'Standing Agility', 'Agility', 60 * 60),
          _buildDrillCard(context, 'Warmup', 'Warmup', 30 * 60),
          _buildDrillCard(context, 'Cooldown', 'Cooldown', 30 * 60),
          _buildDrillCard(context, 'Jumps', 'Lower body', 60 * 60),
          _buildDrillCard(context, 'Running', 'Lower body', 60 * 60),
        ],
      ),
    );
  }

  Widget _buildDrillCard(BuildContext context, String title, String subtitle, int timeInSeconds) {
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
              builder: (context) => DrillScreen(
                title: title, 
                subtitle: subtitle, 
                timeInSeconds: timeInSeconds,
              ),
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
  final int timeInSeconds;

  const DrillScreen({
    super.key, 
    required this.title, 
    required this.subtitle, 
    required this.timeInSeconds
  });

  @override
  State<DrillScreen> createState() => _DrillScreenState();
}

class _DrillScreenState extends State<DrillScreen> {
  late int _workSeconds;
  int _restSeconds = 15; 
  
  late int _timeLeft;
  bool _isWorking = true;
  bool _isPaused = true; 
  Timer? _timer;
  
  // Audio setup
  final FlutterTts _flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _workSeconds = widget.timeInSeconds; 
    _timeLeft = _workSeconds;
    
    // Configure the voice
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5); 
    _flutterTts.setVolume(1.0);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel(); 
    _flutterTts.stop(); // Stop talking if they leave the screen
    super.dispose();
  }

  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
      // If we just hit play, say what to do
      if (!_isPaused) {
        _flutterTts.speak(_isWorking ? "Start" : "Rest");
      }
    });
  }

  void _resetTimer() {
    setState(() {
      _isPaused = true;
      _isWorking = true;
      _timeLeft = _workSeconds;
      _flutterTts.stop();
    });
  }

  void _tick() {
    if (_isPaused) return;

    setState(() {
      if (_timeLeft > 1) {
        _timeLeft--;
      } else {
        // Time is up! Switch between Work and Rest
        if (_isWorking) {
          _isWorking = false;
          _timeLeft = _restSeconds;
          _flutterTts.speak("Rest");
        } else {
          _isWorking = true;
          _timeLeft = _workSeconds;
          _flutterTts.speak("Start");
        }
      }
    });
  }

  String _formatTime(int totalSeconds) {
    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int seconds = totalSeconds % 60;
    
    String h = hours > 0 ? '${hours.toString().padLeft(2, '0')}:' : '';
    String m = minutes.toString().padLeft(2, '0');
    String s = seconds.toString().padLeft(2, '0');
    
    return '$h$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        // SingleChildScrollView fixes the yellow/black stripe overflow error
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 2D Image
              Container(
                height: 200,
                width: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: const DecorationImage(
                    image: AssetImage('assets/pushup.jpg'), 
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              Text(
                _isWorking ? 'WORK' : 'REST',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: _isWorking ? Colors.red : Colors.blue,
                ),
              ),

              Text(
                _formatTime(_timeLeft),
                style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const SizedBox(height: 20),

              IconButton(
                iconSize: 60,
                icon: Icon(_isPaused ? Icons.play_circle_fill : Icons.pause_circle_filled, color: Colors.teal),
                onPressed: _togglePause,
              ),
              
              TextButton(
                onPressed: _resetTimer,
                child: const Text('Reset', style: TextStyle(color: Colors.grey)),
              )
            ],
          ),
        ),
      ),
    );
  }
}