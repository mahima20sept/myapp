import 'package:flutter/material.dart';
import '../theme.dart';
import '../animations/fade_in.dart';
import '../animations/float_animation.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text("Home"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FadeIn(
              child: Text(
                "WELCOME TO LEGAL ASSOCIATES",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  foreground: Paint()
                    ..shader = const LinearGradient(
                      colors: [AppTheme.primary, AppTheme.accent],
                    ).createShader(const Rect.fromLTWH(0, 0, 300, 70)),
                ),
              ),
            ),

            const SizedBox(height: 12),

            FadeIn(
              offsetY: 40,
              child: const Text(
                "\"A HOUSE OF ALL LEGAL SOLUTIONS\"",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color: AppTheme.secondary,
                ),
              ),
            ),

            const SizedBox(height: 24),

            FloatAnimation(
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "Providing expert legal solutions in Taxation, Commercial Laws, "
                    "Corporate Laws and more in Lucknow.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            FadeIn(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _Stat("25+", "Years"),
                  _Stat("500+", "Cases"),
                  _Stat("98%", "Satisfied"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppTheme.primary,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
