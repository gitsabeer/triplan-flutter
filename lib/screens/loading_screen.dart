import 'package:flutter/material.dart';
import 'results_page.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Simulate network delay before transitioning
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const ResultsPage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final accentColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Premium Travel Map Background Image
          Image.network(
            'https://images.unsplash.com/photo-1524850011238-e3d235c7d4c9?w=1600&auto=format&fit=crop&q=80',
            fit: BoxFit.cover,
          ),
          // Dark Glassmorphism Overlay
          Container(
            color: isDark ? Colors.black.withOpacity(0.8) : primaryColor.withOpacity(0.85),
          ),
          Column(
            children: [
              // Minimal Brand Header (No links or buttons)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
                child: Row(
                  children: [
                    const Icon(Icons.travel_explore, size: 32, color: Colors.white),
                    const SizedBox(width: 12),
                    Text('TripTip', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 28, color: Colors.white)),
                  ],
                ),
              ),

              // Centered Loading Content
              Expanded(
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // AI Pulsing Animation Container
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            return Container(
                              width: 140,
                              height: 140,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: accentColor.withOpacity(0.15 + (_controller.value * 0.25)),
                                boxShadow: [
                                  BoxShadow(
                                    color: accentColor.withOpacity(0.3 * _controller.value),
                                    blurRadius: 50,
                                    spreadRadius: 15 * _controller.value,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Container(
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: accentColor,
                                  ),
                                  child: const Icon(Icons.auto_awesome, color: Colors.white, size: 36),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 56),

                        Text(
                          'Personalizing Your Journey',
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 44, color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),

                        Text(
                          'Curating unique itineraries and selecting sustainable experiences for you...',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 22, color: Colors.white70),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 56),

                        // Progress indicator
                        SizedBox(
                          width: 280,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: LinearProgressIndicator(
                              backgroundColor: Colors.white.withOpacity(0.2),
                              valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                              minHeight: 8,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Minimal Clean Footer (No links or buttons)
              Padding(
                padding: const EdgeInsets.only(bottom: 36),
                child: Text('© 2026 TripTip AI Travel Planner. Effortless Exploration.', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
