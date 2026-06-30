import '../../core/constants/app_assets.dart';
import '../models/project_model.dart';

class ProjectData {
  static List<ProjectModel> projects = [
    ProjectModel(
      title: 'E-commerce Flutter App',
      description: 'A full-featured e-commerce application with product catalog, cart, and payment integration.',
      image: AppAssets.project1,
      technologies: ['Flutter', 'Riverpod', 'REST API'],
      features: ['Product Search', 'Cart Management', 'Order History'],
      githubLink: 'https://github.com/yourusername/ecommerce',
    ),
    ProjectModel(
      title: 'Metro Rail NFC Card App',
      description: 'An application to manage and recharge metro rail NFC cards using mobile devices.',
      image: AppAssets.project2,
      technologies: ['Flutter', 'NFC Manager', 'Firebase'],
      features: ['Balance Check', 'Instant Recharge', 'Usage History'],
      githubLink: 'https://github.com/yourusername/metro-nfc',
    ),
    ProjectModel(
      title: 'Food Delivery App',
      description: 'Modern food delivery platform connecting users with local restaurants.',
      image: AppAssets.project3,
      technologies: ['Flutter', 'Google Maps API', 'Node.js'],
      features: ['Live Tracking', 'Multiple Payments', 'Review System'],
      githubLink: 'https://github.com/yourusername/food-delivery',
    ),
    ProjectModel(
      title: 'Weather App',
      description: 'Real-time weather forecasting app with beautiful animations and dynamic backgrounds.',
      image: AppAssets.project4,
      technologies: ['Flutter', 'OpenWeather API', 'Lottie'],
      features: ['Hourly Forecast', 'Location based data', '7-day outlook'],
      githubLink: 'https://github.com/yourusername/weather-app',
    ),
    ProjectModel(
      title: 'Task Management App',
      description: 'A productivity app to manage daily tasks, projects, and deadlines.',
      image: AppAssets.project5,
      technologies: ['Flutter', 'Hive', 'Local Notifications'],
      features: ['Task Categories', 'Reminders', 'Progress Charts'],
      githubLink: 'https://github.com/yourusername/task-app',
    ),
    ProjectModel(
      title: 'Portfolio Website',
      description: 'The very portfolio you are looking at, built with Flutter Web for performance and responsiveness.',
      image: AppAssets.project6,
      technologies: ['Flutter Web', 'Animate', 'Responsive Builder'],
      features: ['Fully Responsive', 'Smooth Scrolling', 'Glassmorphism UI'],
      githubLink: 'https://github.com/yourusername/portfolio',
    ),
  ];
}
