import 'package:flutter/material.dart';
import 'dart:math' as math;
void main() {
  runApp(const ValentineApp());
}

class ValentineApp extends StatelessWidget {
  const ValentineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Happy Valentine\'s Day!',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Pacifico', 
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.red),
          headlineMedium: TextStyle(fontSize: 28, fontStyle: FontStyle.italic, color: Colors.pinkAccent),
          bodyLarge: TextStyle(fontSize: 18, color: Colors.white),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF0F5), 
      ),
      home: const ValentineHomePage(),
    );
  }
}

class ValentineHomePage extends StatefulWidget {
  const ValentineHomePage({super.key});

  @override
  State<ValentineHomePage> createState() => _ValentineHomePageState();
}

class _ValentineHomePageState extends State<ValentineHomePage> {

  final List<String> loveImages = [
    'assets/images/unnamed.jpg',
    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To My Dearest Saniiiii ❤️', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Main Valentine's Message
                Text(
                  'Happy Valentine\'s Day, my love!',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    shadows: [
                      const Shadow(
                        offset: Offset(3.0, 3.0),
                        blurRadius: 3.0,
                        color: Color.fromARGB(100, 0, 0, 0),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  'Every moment with you is a gift. Here\'s to many more beautiful memories together! Forever grateful for having you by my side! ani Thank you maya for always being there for me!!',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                // Displaying images
                ...loveImages.map((imagePath) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20.0),
                      child: Image.asset(
                        imagePath,
                        width: MediaQuery.of(context).size.width * 0.7, // Adjust size as needed
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.broken_image, size: 100, color: Colors.grey);
                        },
                      ),
                    ),
                  );
                }).toList(),
                const SizedBox(height: 30),

                // A closing message
                Text(
                  'With all my love, forever yours.',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.red[600],
                    fontStyle: FontStyle.normal,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



class FloatingHeart extends StatefulWidget {
  const FloatingHeart({super.key});

  @override
  State<FloatingHeart> createState() => _FloatingHeartState();
}

class _FloatingHeartState extends State<FloatingHeart> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late double startPositionX;
  late double speed;
  late double size;

  @override
  void initState() {
    super.initState();
    // Randomize starting position, speed, and size
    startPositionX = math.Random().nextDouble();
    speed = 3 + math.Random().nextDouble() * 4;
    size = 10 + math.Random().nextDouble() * 30;

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: speed.toInt()),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double screenHeight = MediaQuery.of(context).size.height;
        final double screenWidth = MediaQuery.of(context).size.width;
        
        // Calculate the vertical movement from bottom to top
        double yPosition = screenHeight - (_controller.value * (screenHeight + 100));
        // Add a slight horizontal sway
        double xPosition = (startPositionX * screenWidth) + (math.sin(_controller.value * 5) * 20);

        return Positioned(
          left: xPosition,
          top: yPosition,
          child: Icon(  
            Icons.favorite,
            color: Colors.red.withOpacity(0.5),
            size: size,
          ),
        );
      },
    );
  }
}
@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Stack(
      children: [
        // 1. The Background Hearts
        for (int i = 0; i < 15; i++) const FloatingHeart(),

        // 2. Your Main Content (The Scrollable List)
        SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 50),
                Text('Happy Valentine\'s Day!', style: TextStyle(fontSize: 40, color: Colors.red)),
                // ... rest of your image code here ...
              ],
            ),
          ),
        ),
      ],
    ),
  );
}