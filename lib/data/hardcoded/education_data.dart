import '../models/education_model.dart';

class EducationData {
  static List<EducationModel> education = [
    EducationModel(
      degree: 'B.Sc. in Software Engineering',
      institution: 'Daffodil International University (DIU)',
      period: '2022 - 2026',
      description: 'Core focus on Software Architecture & Mobile Ecosystems. Building real-world Flutter applications, studying distributed systems, and working on collaborative capstone projects.',
      subjects: ['Software Architecture', 'Mobile Ecosystems', 'Algorithm Design', 'OOP & Design Patterns', 'Database Systems'],
    ),
    EducationModel(
      degree: 'Higher Secondary Certificate (HSC)',
      institution: 'BCIC College',
      period: '2018 - 2020',
      description: 'Completed Higher Secondary education with a focus on Science. Developed a strong foundation in Mathematics and Physics that fuels analytical problem-solving today.',
      subjects: ['Science Group', 'Mathematics', 'Physics'],
    ),
    EducationModel(
      degree: 'Secondary School Certificate (SSC)',
      institution: 'Subidkhali R.I. Pilot High School',
      period: '2016 - 2018',
      description: 'Completed secondary education with distinction. The early years where curiosity turned into a passion for technology and problem-solving.',
      subjects: ['Science Group', 'Mathematics', 'General Studies'],
    ),
  ];
}
