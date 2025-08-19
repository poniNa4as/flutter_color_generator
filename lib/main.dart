import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Color _bgColor = Colors.blue;
  Color _titleColor = Colors.white;
  final List<Color> _diamondColors = List.generate(6, (_) => Colors.grey);

  void _changeColor() {
    setState(() {
      _bgColor = _randomColor();
      _titleColor = _randomColor();
      for (int i = 0; i < _diamondColors.length; i++) {
        _diamondColors[i] = _randomColor();
      }
    });
  }

  Color _randomColor() {
    return Color.fromARGB(
      255,
      Random().nextInt(256),
      Random().nextInt(256),
      Random().nextInt(256),
    );
  }

  Widget _buildDiamond(Color color, {double size = 20}) {
    return Transform.rotate(
      angle: pi / 4,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        width: size,
        height: size,
        color: color,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Scaffold(
        body: AnimatedContainer(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
          color: _bgColor,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
             
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildDiamond(_diamondColors[0]),
                    const SizedBox(width: 20),
                    _buildDiamond(_diamondColors[1]),
                    const SizedBox(width: 20),
                    _buildDiamond(_diamondColors[2]),
    
                  ],
                ),
                const SizedBox(height: 20),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 600),
                  style: TextStyle(
                    color: _titleColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  child: const Text('Hello there'),
                ),
                const SizedBox(height: 20),
                
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    
                    _buildDiamond(_diamondColors[3]),
                    const SizedBox(width: 20),
                    _buildDiamond(_diamondColors[4]),
                    const SizedBox(width: 20),
                    _buildDiamond(_diamondColors[5]),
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
