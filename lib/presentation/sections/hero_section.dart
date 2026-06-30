import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_texts.dart';
import '../../core/constants/app_links.dart';
import '../../core/utils/responsive.dart';
import '../widgets/custom_button.dart';
import '../widgets/social_icon_button.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      constraints: BoxConstraints(minHeight: size.height),
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isDesktop(context) ? 100 : 20,
        vertical: Responsive.isDesktop(context) ? 0 : 100,
      ),
      child: Responsive(
        desktop: Row(
          children: [
            Expanded(child: _buildTextContent(context)),
            Expanded(child: _buildIllustration(context)),
          ],
        ),
        mobile: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIllustration(context),
            const SizedBox(height: 40),
            _buildTextContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTextContent(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    return Column(
      crossAxisAlignment: isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Hi, I'm",
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 2,
          ),
        ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2, end: 0),
        const SizedBox(height: 10),
        Text(
          AppTexts.name,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: isDesktop ? 64 : 40,
              ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ).animate().fadeIn(delay: 200.ms, duration: 500.ms).slideX(begin: -0.2, end: 0),
        const SizedBox(height: 10),
        ShaderMask(
          shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
          child: Text(
            AppTexts.role,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: Colors.white,
                  fontSize: isDesktop ? 40 : 28,
                ),
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          ),
        ).animate().fadeIn(delay: 400.ms, duration: 500.ms).slideX(begin: -0.2, end: 0),
        const SizedBox(height: 20),
        SizedBox(
          width: 500,
          child: Text(
            AppTexts.bio,
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: isDesktop ? 18 : 16,
                ),
          ),
        ).animate().fadeIn(delay: 600.ms, duration: 500.ms).slideX(begin: -0.2, end: 0),
        const SizedBox(height: 40),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: [
            CustomButton(
              text: "View Projects",
              onPressed: () {
                // Scroll to projects
              },
            ),
            CustomButton(
              text: "Download CV",
              isSecondary: true,
              onPressed: () {},
            ),
          ],
        ).animate().fadeIn(delay: 800.ms, duration: 500.ms),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: isDesktop ? MainAxisAlignment.start : MainAxisAlignment.center,
          children: [
            SocialIconButton(icon: Icons.code, url: AppLinks.github),
            SocialIconButton(icon: Icons.business, url: AppLinks.linkedin),
            SocialIconButton(icon: Icons.facebook, url: AppLinks.facebook),
            SocialIconButton(icon: Icons.email, url: "mailto:${AppTexts.contactEmail}"),
          ],
        ).animate().fadeIn(delay: 1000.ms, duration: 500.ms),
      ],
    );
  }

  Widget _buildIllustration(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final double size = isDesktop ? 400 : 250;

    return Center(
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              AppColors.primary.withOpacity(0.2),
              Colors.transparent,
            ],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircleAvatar(
              radius: size * 0.35,
              backgroundColor: AppColors.cardBackground,
              child: Icon(Icons.person, size: size * 0.35, color: AppColors.primary),
            ),
            ...List.generate(3, (index) {
              return Container(
                height: size * 0.8 + (index * 20),
                width: size * 0.8 + (index * 20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.1),
                    width: 2,
                  ),
                ),
              ).animate(onPlay: (controller) => controller.repeat())
                .scale(duration: (2000 + index * 500).ms, curve: Curves.easeInOut)
                .fadeOut();
            }),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 1000.ms).scale();
  }
}
