class EducationModel {
  final String degree;
  final String institution;
  final String period;
  final String description;
  final List<String> subjects;

  EducationModel({
    required this.degree,
    required this.institution,
    required this.period,
    required this.description,
    this.subjects = const [],
  });
}
