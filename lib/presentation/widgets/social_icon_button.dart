import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/url_launcher_helper.dart';

class SocialIconButton extends StatefulWidget {
  final IconData icon;
  final String url;

  const SocialIconButton({
    super.key,
    required this.icon,
    required this.url,
  });

  @override
  State<SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<SocialIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: IconButton(
        onPressed: () => UrlLauncherHelper.launchURL(widget.url),
        icon: Icon(
          widget.icon,
          color: _isHovered ? AppColors.primary : AppColors.textSecondary,
          size: 28,
        ),
      ),
    );
  }
}
