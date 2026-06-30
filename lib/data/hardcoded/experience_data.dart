import '../models/experience_model.dart';

class ExperienceData {
  static List<ExperienceModel> experiences = [
    ExperienceModel(
      role: 'Senior Flutter Developer',
      company: 'Tech Solutions Inc.',
      period: '2022 - Present',
      description: 'Leading the mobile development team to build scalable cross-platform applications. Focused on performance optimization and clean architecture.',
      technologies: ['Flutter', 'Dart', 'Riverpod', 'Firebase', 'CI/CD'],
    ),
    ExperienceModel(
      role: 'Flutter Developer',
      company: 'Digital Innovations',
      period: '2020 - 2022',
      description: 'Developed and maintained multiple Flutter applications for clients in various industries including fintech and healthcare.',
      technologies: ['Flutter', 'Bloc', 'REST API', 'SQLite'],
    ),
    ExperienceModel(
      role: 'Junior Mobile Developer',
      company: 'App Crafts',
      period: '2019 - 2020',
      description: 'Assisted in building UI components and integrating backend services for Android and iOS applications.',
      technologies: ['Flutter', 'Dart', 'Git', 'Provider'],
    ),
  ];
}
