import 'package:flutter/material.dart';
import '../theme.dart';
import '../animations/slide_in.dart';
import '../animations/fade_in.dart';
import '../widgets/contact_form.dart';
import '../widgets/contact_info_card.dart';
import '../widgets/business_hours_card.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text("Contact"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SlideIn(from: SlideFrom.left, child: ContactForm()),
            const SizedBox(height: 20),
            SlideIn(from: SlideFrom.right, child: ContactInfoCard()),
            const SizedBox(height: 20),
            FadeIn(child: BusinessHoursCard()),
          ],
        ),
      ),
    );
  }
}
