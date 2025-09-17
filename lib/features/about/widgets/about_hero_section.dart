import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AboutHeroSection extends StatelessWidget {
  const AboutHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = ResponsiveBreakpoints.of(context).largerThan(TABLET);

    return Container(
      height: isDesktop ? 400 : 300,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            const Color(0xFF1E3A8A).withOpacity(0.9),
            const Color(0xFFFF6B35).withOpacity(0.8),
          ],
        ),
        image: const DecorationImage(
          image: AssetImage('assets/images/about_hero.jpg'),
          fit: BoxFit.cover,
          opacity: 0.3,
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 80 : 20,
          vertical: 40,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.about,
              style: TextStyle(
                color: Colors.white,
                fontSize: isDesktop ? 48 : 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              constraints: BoxConstraints(
                maxWidth: isDesktop ? 600 : double.infinity,
              ),
              child: Text(
                'Building dreams, creating communities, shaping the future of real estate in Egypt.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: isDesktop ? 18 : 16,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}