import 'package:flutter/material.dart';
import '../models/service_model.dart';

class ServiceData {
  static List<ServiceModel> services = [
    ServiceModel(
      title: 'Mobile App Development',
      description: 'Building high-quality, responsive, and performance-optimized mobile applications for Android and iOS using Flutter.',
      icon: Icons.phone_android,
    ),
    ServiceModel(
      title: 'Web Development',
      description: 'Creating professional and responsive web applications using Flutter Web with modern UI/UX design.',
      icon: Icons.web,
    ),
    ServiceModel(
      title: 'UI/UX Design to Flutter',
      description: 'Converting Figma, Adobe XD, or Sketch designs into pixel-perfect Flutter code.',
      icon: Icons.design_services,
    ),
    ServiceModel(
      title: 'REST API Integration',
      description: 'Integrating complex REST APIs and handling data efficiently using modern state management.',
      icon: Icons.api,
    ),
    ServiceModel(
      title: 'App Bug Fixing',
      description: 'Identifying and fixing bugs, performance bottlenecks, and improving existing codebases.',
      icon: Icons.bug_report,
    ),
    ServiceModel(
      title: 'Firebase Integration',
      description: 'Implementing Firebase Authentication, Cloud Firestore, Storage, and Push Notifications.',
      icon: Icons.cloud_done,
    ),
  ];
}
