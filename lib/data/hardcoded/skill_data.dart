import 'package:flutter/material.dart';
import '../models/skill_model.dart';

class SkillData {
  static List<SkillModel> mobileSkills = [
    SkillModel(name: 'Flutter', icon: Icons.mobile_friendly, proficiency: 0.95),
    SkillModel(name: 'Dart', icon: Icons.code, proficiency: 0.95),
    SkillModel(name: 'Android', icon: Icons.android, proficiency: 0.8),
    SkillModel(name: 'iOS', icon: Icons.phone_iphone, proficiency: 0.75),
  ];

  static List<SkillModel> stateManagement = [
    SkillModel(name: 'Riverpod', icon: Icons.layers, proficiency: 0.9),
    SkillModel(name: 'Provider', icon: Icons.stream, proficiency: 0.9),
    SkillModel(name: 'Bloc', icon: Icons.extension, proficiency: 0.85),
  ];

  static List<SkillModel> backendSkills = [
    SkillModel(name: 'REST API', icon: Icons.api, proficiency: 0.9),
    SkillModel(name: 'Firebase', icon: Icons.local_fire_department, proficiency: 0.85),
    SkillModel(name: 'JSON', icon: Icons.data_object, proficiency: 0.95),
  ];

  static List<SkillModel> databaseSkills = [
    SkillModel(name: 'SQLite', icon: Icons.storage, proficiency: 0.85),
    SkillModel(name: 'Hive', icon: Icons.hive, proficiency: 0.8),
    SkillModel(name: 'Shared Prefs', icon: Icons.settings_applications, proficiency: 0.95),
  ];

  static List<SkillModel> tools = [
    SkillModel(name: 'Git', icon: Icons.account_tree, proficiency: 0.9),
    SkillModel(name: 'GitHub', icon: Icons.source, proficiency: 0.9),
    SkillModel(name: 'VS Code', icon: Icons.terminal, proficiency: 0.95),
    SkillModel(name: 'Figma', icon: Icons.design_services, proficiency: 0.7),
  ];
}
