import 'package:flutter/material.dart';
import '../widgets/hero_section.dart';
import '../widgets/quick_nav_section.dart';
import '../widgets/about_preview_section.dart';
import '../widgets/contact_preview_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Section
          HeroSection(),

          // Quick Navigation Section
          QuickNavSection(),

          // About Preview Section
          AboutPreviewSection(),

          // Contact Preview Section
          ContactPreviewSection(),
        ],
      ),
    );
  }
}
