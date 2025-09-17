import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../projects/widgets/category_card.dart';

class QuickNavSection extends StatelessWidget {
  const QuickNavSection({super.key});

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
            l10n.exploreProjects,
            style: TextStyle(
              fontSize: isDesktop ? 32 : 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E3A8A),
            ),
          ),
          const SizedBox(height: 40),

          // Project categories grid
          GridView.count(
            crossAxisCount: isDesktop ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            children: [
              CategoryCard(
                title: l10n.apartments,
                icon: Icons.apartment,
                color: const Color(0xFFFF6B35),
              ),
              CategoryCard(
                title: l10n.shops,
                icon: Icons.store,
                color: const Color(0xFF10B981),
              ),
              CategoryCard(
                title: l10n.buildings,
                icon: Icons.business,
                color: const Color(0xFF8B5CF6),
              ),
              CategoryCard(
                title: l10n.malls,
                icon: FontAwesomeIcons.shop,
                color: const Color(0xFFF59E0B),
              ),
            ],
          ),
        ],
      ),
    );
  }
}