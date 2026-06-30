class ProjectModel {
  final String title;
  final String description;
  final String image;
  final List<String> technologies;
  final List<String> features;
  final String? liveDemoLink;
  final String? githubLink;

  ProjectModel({
    required this.title,
    required this.description,
    required this.image,
    required this.technologies,
    required this.features,
    this.liveDemoLink,
    this.githubLink,
  });
}
