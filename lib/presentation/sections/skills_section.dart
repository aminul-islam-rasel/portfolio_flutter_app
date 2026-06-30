import 'package:flutter/material.dart';
import '../../core/utils/responsive.dart';
import '../../data/hardcoded/skill_data.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_card.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 100,
        horizontal: Responsive.isDesktop(context) ? 100 : 20,
      ),
      child: Column(
        children: [
          const SectionTitle(
            title: "My Skills",
            subtitle: "The technologies and tools I use to bring ideas to life.",
          ),
          const SizedBox(height: 60),
          _buildSkillCategory(context, "Mobile Development", SkillData.mobileSkills),
          const SizedBox(height: 40),
          _buildSkillCategory(context, "State Management", SkillData.stateManagement),
          const SizedBox(height: 40),
          _buildSkillCategory(context, "Backend & Database", [...SkillData.backendSkills, ...SkillData.databaseSkills]),
          const SizedBox(height: 40),
          _buildSkillCategory(context, "Tools & UI/UX", SkillData.tools),
        ],
      ),
    );
  }

  Widget _buildSkillCategory(BuildContext context, String title, List skills) {
    int crossAxisCount = Responsive.isDesktop(context) ? 4 : (Responsive.isTablet(context) ? 3 : 2);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1.5,
          ),
          itemCount: skills.length,
          itemBuilder: (context, index) {
            return SkillCard(skill: skills[index]);
          },
        ),
      ],
    );
  }
}
