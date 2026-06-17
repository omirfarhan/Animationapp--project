import 'package:animationproject/Animation/animatedandtransform.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData.dark().copyWith(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(fontSize: 22),
        ),
      ),
      home: const FlutterAnimation(),
    );
  }
}

class FlutterAnimation extends StatefulWidget {
  const FlutterAnimation({super.key});

  @override
  State<FlutterAnimation> createState() => _FlutterAnimationState();
}

class _FlutterAnimationState extends State<FlutterAnimation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animation design')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Feature of animation', style: TextStyle(fontSize: 22)),
            Container(
              height: 400,
              width: 250,
              decoration: BoxDecoration(
                border: Border.fromBorderSide(BorderSide(color: Colors.white)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Column(
                  children: [
                    const Text(
                      'AnimatedBuilder and Transform',
                      style: TextStyle(fontSize: 13),
                    ),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(10, 25),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        backgroundColor: const Color.fromARGB(
                          255,
                          159,
                          150,
                          70,
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Animatedandtransform(),
                          ),
                        );
                      },
                      child: const Text(
                        'Example 1',
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                    Divider(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
