import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../widgets/custom_navbar.dart';
import '../sections/hero_section.dart';
import '../sections/about_section.dart';
import '../sections/skills_section.dart';
import '../sections/projects_section.dart';
import '../sections/experience_section.dart';
import '../sections/services_section.dart';
import '../sections/education_section.dart';
import '../sections/contact_section.dart';
import '../sections/footer_section.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(7, (index) => GlobalKey());
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    
    double scrollPos = _scrollController.offset;
    if (scrollPos < 700) {
      if (_activeIndex != 0) setState(() => _activeIndex = 0);
    } else if (scrollPos < 1400) {
      if (_activeIndex != 1) setState(() => _activeIndex = 1);
    } else if (scrollPos < 2100) {
      if (_activeIndex != 2) setState(() => _activeIndex = 2);
    }
  }

  void _scrollToSection(int index) {
    if (index < 0 || index >= _sectionKeys.length) return;
    
    final key = _sectionKeys[index];
    // context চেক এবং ইমিডিয়েট লেআউট নিশ্চিত করার জন্য WidgetsBinding ব্যবহার
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (key.currentContext != null) {
        Scrollable.ensureVisible(
          key.currentContext!,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
        setState(() => _activeIndex = index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      endDrawer: Drawer(
        backgroundColor: AppColors.background,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
              child: const Center(
                child: Text(
                  'PORTFOLIO',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            _drawerItem('Home', 0),
            _drawerItem('About', 1),
            _drawerItem('Skills', 2),
            _drawerItem('Projects', 3),
            _drawerItem('Experience', 4),
            _drawerItem('Services', 5),
            _drawerItem('Contact', 6),
          ],
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(key: _sectionKeys[0]),
                AboutSection(key: _sectionKeys[1]),
                SkillsSection(key: _sectionKeys[2]),
                ProjectsSection(key: _sectionKeys[3]),
                ExperienceSection(key: _sectionKeys[4]),
                ServicesSection(key: _sectionKeys[5]),
                const EducationSection(),
                ContactSection(key: _sectionKeys[6]),
                const FooterSection(),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: CustomNavbar(
              onMenuTap: _scrollToSection,
              activeIndex: _activeIndex,
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(String title, int index) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () {
        Navigator.pop(context);
        _scrollToSection(index);
      },
    );
  }
}
