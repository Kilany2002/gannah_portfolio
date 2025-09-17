import 'package:flutter/material.dart';
import 'package:gannah_portfolio/features/home/widgets/contact_preview_section.dart';
import '../widgets/about_hero_section.dart';
import '../widgets/mission_section.dart';
import '../widgets/vision_section.dart';
import '../widgets/history_section.dart';
import '../widgets/values_section.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Section
          AboutHeroSection(),

          // Mission Section
          MissionSection(),

          // Vision Section
          VisionSection(),

          // History Section
          HistorySection(),

          // Values Section
          ValuesSection(),
          ContactPreviewSection(),
        ],
      ),
    );
  }
}
