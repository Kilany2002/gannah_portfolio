import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HistorySection extends StatelessWidget {
  const HistorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = ResponsiveBreakpoints.of(context).largerThan(TABLET);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : 20,
        vertical: 60,
      ),
      child: Column(
        children: [
          Text(
            l10n.ourHistory,
            style: TextStyle(
              fontSize: isDesktop ? 32 : 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E3A8A),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Text(
              l10n.historyText,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Color(0xFF6B7280),
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 40),

          // Timeline
          if (isDesktop)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                TimelineItem(year: '2010', milestone: 'Company Founded'),
                TimelineItem(year: '2015', milestone: '50+ Projects'),
                TimelineItem(year: '2020', milestone: '100+ Projects'),
                TimelineItem(year: '2024', milestone: 'Award Winner'),
              ],
            )
          else
            const Column(
              children: [
                TimelineItem(year: '2010', milestone: 'Company Founded'),
                SizedBox(height: 20),
                TimelineItem(year: '2015', milestone: '50+ Projects'),
                SizedBox(height: 20),
                TimelineItem(year: '2020', milestone: '100+ Projects'),
                SizedBox(height: 20),
                TimelineItem(year: '2024', milestone: 'Award Winner'),
              ],
            ),
        ],
      ),
    );
  }
}

class TimelineItem extends StatelessWidget {
  final String year;
  final String milestone;

  const TimelineItem({
    super.key,
    required this.year,
    required this.milestone,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFFFF6B35),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              year,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          milestone,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}