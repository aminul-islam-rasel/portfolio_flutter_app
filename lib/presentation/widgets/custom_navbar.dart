import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_texts.dart';
import '../../core/utils/responsive.dart';

class CustomNavbar extends StatelessWidget {
  final Function(int) onMenuTap;
  final int activeIndex;

  const CustomNavbar({
    super.key,
    required this.onMenuTap,
    required this.activeIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.8),
        border: const Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Row(
        children: [
          Text(
            AppTexts.name.toUpperCase(),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: AppColors.primary,
            ),
          ),
          const Spacer(),
          if (Responsive.isDesktop(context))
            Row(
              children: [
                _navItem('Home', 0),
                _navItem('About', 1),
                _navItem('Skills', 2),
                _navItem('Projects', 3),
                _navItem('Experience', 4),
                _navItem('Services', 5),
                _navItem('Contact', 6),
              ],
            )
          else
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
        ],
      ),
    );
  }

  Widget _navItem(String title, int index) {
    bool isActive = activeIndex == index;
    return InkWell(
      onTap: () => onMenuTap(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                color: isActive ? AppColors.primary : AppColors.textSecondary,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 2,
              width: isActive ? 20 : 0,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
