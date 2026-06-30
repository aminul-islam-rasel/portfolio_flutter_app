import 'package:flutter/material.dart';
import '../../core/utils/responsive.dart';
import '../../data/hardcoded/experience_data.dart';
import '../widgets/experience_timeline.dart';
import '../widgets/section_title.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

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
            title: "Work Experience",
            subtitle: "My professional journey and the roles I've held.",
          ),
          const SizedBox(height: 60),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              children: List.generate(ExperienceData.experiences.length, (index) {
                return ExperienceTimeline(
                  experience: ExperienceData.experiences[index],
                  isLast: index == ExperienceData.experiences.length - 1,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
