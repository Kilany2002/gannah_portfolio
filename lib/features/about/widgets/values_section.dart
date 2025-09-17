import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ValuesSection extends StatelessWidget {
  const ValuesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.of(context).largerThan(TABLET);

    return Container(
      color: const Color(0xFFF9FAFB),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : 20,
        vertical: 60,
      ),
      child: Column(
        children: [
          Text(
            'Our Values',
            style: TextStyle(
              fontSize: isDesktop ? 32 : 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E3A8A),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          GridView.count(
            crossAxisCount: isDesktop ? 3 : 1,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 30,
            mainAxisSpacing: 30,
            childAspectRatio: isDesktop ? 1 : 3,
            children: const [
              ValueCard(
                title: 'Excellence',
                description: 'We strive for the highest quality in every project we undertake.',
                icon: Icons.star,
                color: Color(0xFFFF6B35),
              ),
              ValueCard(
                title: 'Integrity',
                description: 'We conduct business with honesty, transparency, and ethical practices.',
                icon: Icons.handshake,
                color: Color(0xFF10B981),
              ),
              ValueCard(
                title: 'Innovation',
                description: 'We embrace new technologies and creative solutions in our developments.',
                icon: Icons.lightbulb,
                color: Color(0xFF8B5CF6),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ValueCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const ValueCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 32,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF6B7280),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}