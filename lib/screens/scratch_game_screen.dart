import 'package:flutter/material.dart';
import 'dart:math';

class ScratchGameScreen extends StatefulWidget {
  const ScratchGameScreen({super.key});

  @override
  State<ScratchGameScreen> createState() => _ScratchGameScreenState();
}

class _ScratchGameScreenState extends State<ScratchGameScreen> {
  final List<Offset?> _points = [];
  double _scratchedPercentage = 0.0;
  bool _isRevealed = false;
  int _rewardAmount = 0;
  String _rewardType = '';

  @override
  void initState() {
    super.initState();
    _generateReward();
  }

  void _generateReward() {
    final random = Random();
    final rewards = [
      {'amount': 50, 'type': 'Coins'},
      {'amount': 100, 'type': 'Coins'},
      {'amount': 150, 'type': 'Coins'},
      {'amount': 200, 'type': 'Coins'},
      {'amount': 500, 'type': 'Coins'},
    ];
    final selectedReward = rewards[random.nextInt(rewards.length)];
    _rewardAmount = selectedReward['amount'] as int;
    _rewardType = selectedReward['type'] as String;
  }

  void _addPoint(Offset point) {
    setState(() {
      _points.add(point);
      _calculateScratchedArea();
    });
  }

  void _calculateScratchedArea() {
    if (_points.length > 50) {
      _scratchedPercentage = min(1.0, _points.length / 500);
      if (_scratchedPercentage > 0.6 && !_isRevealed) {
        setState(() {
          _isRevealed = true;
        });
      }
    }
  }

  void _resetGame() {
    setState(() {
      _points.clear();
      _scratchedPercentage = 0.0;
      _isRevealed = false;
      _generateReward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Scratch & Win',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Instructions
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFB55BE2), Color(0xFFFF3D96)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(255, 255, 255, 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.info_outline,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Scratch the card to reveal your reward!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                // Scratch Card
                Expanded(
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 1.2,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromRGBO(0, 0, 0, 0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Stack(
                            children: [
                              // Reward Background
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF00D9A3),
                                      Color(0xFF00B894),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text(
                                        'YOU WON!',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 2,
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/images/coin.png',
                                            width: 40,
                                            height: 40,
                                          ),
                                          const SizedBox(width: 12),
                                          Text(
                                            '$_rewardAmount',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 48,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        _rewardType,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              // Scratch Layer
                              if (!_isRevealed)
                                GestureDetector(
                                  onPanUpdate: (details) {
                                    _addPoint(details.localPosition);
                                  },
                                  onPanEnd: (details) {
                                    setState(() {
                                      _points.add(null);
                                    });
                                  },
                                  child: CustomPaint(
                                    painter: ScratchPainter(_points),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xFFB946D3),
                                            Color(0xFF9D4EDD),
                                          ],
                                        ),
                                      ),
                                      child: Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.touch_app,
                                              color: const Color.fromRGBO(
                                                255,
                                                255,
                                                255,
                                                0.8,
                                              ),
                                              size: 60,
                                            ),
                                            const SizedBox(height: 16),
                                            Text(
                                              'SCRATCH HERE',
                                              style: TextStyle(
                                                color: const Color.fromRGBO(
                                                  255,
                                                  255,
                                                  255,
                                                  0.9,
                                                ),
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 3,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // Action Buttons
                if (_isRevealed)
                  Column(
                    children: [
                      // Claim Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // TODO: Add claim reward logic
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Claimed $_rewardAmount $_rewardType!',
                                ),
                                backgroundColor: const Color(0xFF00D9A3),
                              ),
                            );
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00D9A3),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Claim Reward',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Play Again Button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: _resetGame,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Colors.white,
                              width: 2,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Play Again',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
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

class ScratchPainter extends CustomPainter {
  final List<Offset?> points;

  ScratchPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.transparent
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 40.0
      ..blendMode = BlendMode.clear;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      }
    }
  }

  @override
  bool shouldRepaint(ScratchPainter oldDelegate) {
    return oldDelegate.points != points;
  }
}
