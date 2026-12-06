
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ZunoApp());
}

class ZunoApp extends StatelessWidget {
  const ZunoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZUNO',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101713),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F5B),
          brightness: Brightness.dark,
        ),
        fontFamily: 'Arial',
      ),
      home: const ZunoHomePage(),
    );
  }
}

class ZunoHomePage extends StatelessWidget {
  const ZunoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFF123D2D),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: const Color(0xFFC5A45E),
                      width: 1.5,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Z',
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFD6B66F),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'ZUNO',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 8,
                    color: Color(0xFFE1C47E),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'One Platform. Every Business.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFB5BDB7),
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 45),
                const CircularProgressIndicator(
                  color: Color(0xFFD6B66F),
                  strokeWidth: 2,
                ),
                const SizedBox(height: 18),
                const Text(
                  'YOUR BUSINESS PLATFORM',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 2,
                    color: Color(0xFF9BA69E),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
