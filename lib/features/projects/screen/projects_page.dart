import 'package:flutter/material.dart';
import 'package:gannah_portfolio/features/home/widgets/contact_preview_section.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../widgets/projects_filters.dart';
import '../widgets/projects_grid.dart';
import '../widgets/image_carousel.dart';
import '../../../models/project.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  String selectedStatus = 'all'; // all, finished, ongoing
  String selectedCategory = 'all'; // all, apartments, shops, buildings, malls

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = ResponsiveBreakpoints.of(context).largerThan(TABLET);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 80 : 20,
              vertical: 40,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Page Title
                Text(
                  l10n.projects,
                  style: TextStyle(
                    fontSize: isDesktop ? 36 : 28,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E3A8A),
                  ),
                ),
                const SizedBox(height: 40),

                // Filter Tabs and Category Filters
                ProjectsFilters(
                  selectedStatus: selectedStatus,
                  selectedCategory: selectedCategory,
                  onStatusChanged:
                      (status) => setState(() => selectedStatus = status),
                  onCategoryChanged:
                      (category) => setState(() => selectedCategory = category),
                ),

                const SizedBox(height: 40),

                // Projects Grid
                ProjectsGrid(
                  projects: _getFilteredProjects(l10n),
                  onProjectTap: _showProjectDetails,
                ),
              ],
            ),
          ),
          // ContactPreviewSection outside padding for full width
          ContactPreviewSection(),
        ],
      ),
    );
  }

  void _showProjectDetails(Project project) {
    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              width:
                  ResponsiveBreakpoints.of(context).largerThan(TABLET)
                      ? 600
                      : null,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          project.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E3A8A),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Image Gallery Carousel
                  ImageCarousel(images: project.gallery, height: 300),

                  const SizedBox(height: 20),

                  Text(
                    project.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Color(0xFF374151),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 20,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 8),
                      Text(
                        project.location,
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }

  List<Project> _getFilteredProjects(AppLocalizations l10n) {
    List<Project> allProjects = _getSampleProjects(l10n);

    return allProjects.where((project) {
      // Filter by status
      bool statusMatch =
          selectedStatus == 'all' ||
          (selectedStatus == 'finished' && project.isFinished) ||
          (selectedStatus == 'ongoing' && !project.isFinished);

      // Filter by category
      bool categoryMatch =
          selectedCategory == 'all' || project.category == selectedCategory;

      return statusMatch && categoryMatch;
    }).toList();
  }

  List<Project> _getSampleProjects(AppLocalizations l10n) {
    return [
      Project(
        name: 'Royal Gardens Apartments',
        nameAr: 'شقق الحدائق الملكية',
        location: 'New Cairo',
        description:
            'Luxurious residential apartments with modern amenities and beautiful garden views.',
        descriptionAr:
            'شقق سكنية فاخرة بوسائل راحة حديثة ومناظر جميلة للحدائق.',
        category: 'apartments',
        isFinished: true,
        imageUrl: 'assets/images/gannah.jpg',
        gallery: [
          'assets/images/gannah.jpg',
          'assets/images/gannah.jpg',
          'assets/images/gannah.jpg',
        ],
      ),
      Project(
        name: 'Golden Mall Complex',
        nameAr: 'مجمع المول الذهبي',
        location: 'Nasr City',
        description:
            'A modern shopping complex with retail stores, restaurants, and entertainment facilities.',
        descriptionAr: 'مجمع تسوق حديث يضم متاجر ومطاعم ومرافق ترفيهية.',
        category: 'malls',
        isFinished: false,
        imageUrl: 'assets/images/gannah.jpg',
        gallery: [
          'assets/images/gannah.jpg',
          'assets/images/gannah.jpg',
          'assets/images/gannah.jpg',
        ],
      ),
      Project(
        name: 'Business Tower',
        nameAr: 'برج الأعمال',
        location: 'Downtown',
        description:
            'A premium office building with state-of-the-art facilities for businesses.',
        descriptionAr: 'مبنى مكاتب متميز بمرافق حديثة للشركات.',
        category: 'buildings',
        isFinished: true,
        imageUrl: 'assets/images/gannah.jpg',
        gallery: [
          'assets/images/gannah.jpg',
          'assets/images/gannah.jpg',
          'assets/images/gannah.jpg',
        ],
      ),
      Project(
        name: 'Retail Plaza',
        nameAr: 'ساحة المحلات التجارية',
        location: 'Heliopolis',
        description: 'Commercial shops and retail spaces in a prime location.',
        descriptionAr: 'محلات تجارية ومساحات للبيع في موقع مميز.',
        category: 'shops',
        isFinished: false,
        imageUrl: 'assets/images/gannah.jpg',
        gallery: [
          'assets/images/gannah.jpg',
          'assets/images/gannah.jpg',
          'assets/images/gannahs.jpg',
        ],
      ),
    ];
  }
}
