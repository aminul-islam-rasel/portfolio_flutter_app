import 'package:flutter/material.dart';
import '../../core/utils/responsive.dart';
import '../../data/hardcoded/service_data.dart';
import '../widgets/section_title.dart';
import '../widgets/service_card.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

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
            title: "My Services",
            subtitle: "What I can do for you and your business.",
          ),
          const SizedBox(height: 60),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: ServiceData.services.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: Responsive.isDesktop(context) ? 3 : (Responsive.isTablet(context) ? 2 : 1),
              crossAxisSpacing: 30,
              mainAxisSpacing: 30,
              childAspectRatio: Responsive.isDesktop(context) ? 1.1 : 1.3,
            ),
            itemBuilder: (context, index) {
              return ServiceCard(service: ServiceData.services[index]);
            },
          ),
        ],
      ),
    );
  }
}
