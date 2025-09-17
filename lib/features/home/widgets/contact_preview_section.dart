import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'contact_item.dart';
// If you use FontAwesome for Facebook icon, uncomment the next line:
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactPreviewSection extends StatelessWidget {
  const ContactPreviewSection({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      // Optionally handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = ResponsiveBreakpoints.of(context).largerThan(TABLET);

    // Replace with your actual Facebook URLs
    final facebookUrl = 'https://facebook.com/yourcompany';
    final developerFacebookUrl =
        'https://www.facebook.com/Dawwar.Software'; // <-- Add this

    return Container(
      color: Colors.grey,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : 20,
        vertical: 60,
      ),
      child: Column(
        children: [
          Text(
            l10n.contactUs,
            style: TextStyle(
              fontSize: isDesktop ? 32 : 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E3A8A),
            ),
          ),
          const SizedBox(height: 40),

          if (isDesktop)
            Row(
              children: [
                Expanded(
                  child: ContactItem(
                    title: l10n.phone,
                    value: l10n.companyPhone,
                    icon: Icons.phone,
                    onTap: () => _launchUrl('tel:${l10n.companyPhone}'),
                  ),
                ),

                const SizedBox(width: 30),
                Expanded(
                  child: ContactItem(
                    title: l10n.address,
                    value: l10n.companyAddress,
                    icon: Icons.location_on,
                    onTap:
                        () => _launchUrl(
                          'https://maps.google.com/?q=${Uri.encodeComponent(l10n.companyAddress)}',
                        ),
                  ),
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: ContactItem(
                    title: 'Facebook',
                    value: 'جنة طيبة',
                    // icon: FontAwesomeIcons.facebook, // If using FontAwesome
                    icon: Icons.facebook, // Use this if not using FontAwesome
                    onTap: () => _launchUrl(facebookUrl),
                  ),
                ),
              ],
            )
          else
            Column(
              children: [
                ContactItem(
                  title: l10n.phone,
                  value: l10n.companyPhone,
                  icon: Icons.phone,
                  onTap: () => _launchUrl('tel:${l10n.companyPhone}'),
                ),

                const SizedBox(height: 20),
                ContactItem(
                  title: l10n.address,
                  value: l10n.companyAddress,
                  icon: Icons.location_on,
                  onTap:
                      () => _launchUrl(
                        'https://maps.google.com/?q=${Uri.encodeComponent(l10n.companyAddress)}',
                      ),
                ),
                const SizedBox(height: 20),
                ContactItem(
                  title: 'Facebook',
                  value: 'جنة طيبة',
                  // icon: FontAwesomeIcons.facebook, // If using FontAwesome
                  icon: Icons.facebook, // Use this if not using FontAwesome
                  onTap: () => _launchUrl(facebookUrl),
                ),
              ],
            ),

          const SizedBox(height: 40),

          // Powered by section
          Column(
            children: [
              Text(
                'Developed by',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap:
                    () => _launchUrl(
                      developerFacebookUrl,
                    ), // <-- Use developer link here
                child: Image.asset(
                  'assets/logos/powered.png',
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
