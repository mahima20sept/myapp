import 'package:flutter/material.dart';
import '../theme.dart';
import '../animations/fade_in.dart';
import '../animations/slide_in.dart';
import '../animations/float_animation.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text("About"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FadeIn(
              child: Column(
                children: const [
                  CircleAvatar(radius: 60),
                  SizedBox(height: 12),
                  Text(
                    "Anoop Srivastava",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary,
                    ),
                  ),
                  Text(
                    "Legal Advisor – Sales & GST Specialist",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            SlideIn(
              from: SlideFrom.left,
              child: _infoCard(
                "Professional Experience",
                "25+ years of experience in taxation and commercial laws.",
              ),
            ),

            const SizedBox(height: 16),

            SlideIn(
              from: SlideFrom.right,
              child: _infoCard(
                "Education & Certification",
                "LLB, GST Certification, Corporate Law specialization.",
              ),
            ),

            const SizedBox(height: 16),

            FloatAnimation(
              child: _infoCard(
                "About Practice",
                "Providing trusted legal services across Lucknow.",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String title, String text) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 10),
            Text(text, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
