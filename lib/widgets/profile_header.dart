import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/about_data.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 70,
          backgroundColor: AppTheme.accent.withOpacity(0.2),
          backgroundImage: const AssetImage("assets/images/profile.jpg"),
        ),
        const SizedBox(height: 16),
        Text(
          AboutData.name,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppTheme.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          AboutData.designation,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
