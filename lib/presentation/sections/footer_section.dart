import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_texts.dart';
import '../../core/constants/app_links.dart';
import '../widgets/social_icon_button.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      decoration: const BoxDecoration(
        color: AppColors.backgroundDarker,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        children: [
          Text(
            AppTexts.name.toUpperCase(),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Building the future of mobile and web with Flutter.",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SocialIconButton(icon: Icons.code, url: AppLinks.github),
              SocialIconButton(icon: Icons.business, url: AppLinks.linkedin),
              SocialIconButton(icon: Icons.facebook, url: AppLinks.facebook),
              SocialIconButton(icon: Icons.email, url: "mailto:${AppTexts.contactEmail}"),
            ],
          ),
          const SizedBox(height: 40),
          const Divider(color: AppColors.border, thickness: 1),
          const SizedBox(height: 40),
          Text(
            "© ${DateTime.now().year} ${AppTexts.name}. All rights reserved.",
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
