import 'package:flutter/material.dart';

class SkillModel {
  final String name;
  final IconData icon;
  final double proficiency; // 0.0 to 1.0

  SkillModel({
    required this.name,
    required this.icon,
    this.proficiency = 1.0,
  });
}
