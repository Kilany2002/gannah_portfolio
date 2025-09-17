import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ProjectsFilters extends StatefulWidget {
  final String selectedStatus;
  final String selectedCategory;
  final Function(String) onStatusChanged;
  final Function(String) onCategoryChanged;

  const ProjectsFilters({
    super.key,
    required this.selectedStatus,
    required this.selectedCategory,
    required this.onStatusChanged,
    required this.onCategoryChanged,
  });

  @override
  State<ProjectsFilters> createState() => _ProjectsFiltersState();
}

class _ProjectsFiltersState extends State<ProjectsFilters> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Status Filter Tabs
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildFilterTab(
                'all',
                l10n.projects,
                widget.selectedStatus == 'all',
              ),
              _buildFilterTab(
                'finished',
                l10n.finishedProjects,
                widget.selectedStatus == 'finished',
              ),
              _buildFilterTab(
                'ongoing',
                l10n.ongoingProjects,
                widget.selectedStatus == 'ongoing',
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Category Filter
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildCategoryChip('all', l10n.allCategories),
              const SizedBox(width: 8),
              _buildCategoryChip('apartments', l10n.apartments),
              const SizedBox(width: 8),
              _buildCategoryChip('shops', l10n.shops),
              const SizedBox(width: 8),
              _buildCategoryChip('buildings', l10n.buildings),
              const SizedBox(width: 8),
              _buildCategoryChip('malls', l10n.malls),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterTab(String value, String label, bool isSelected) {
    return GestureDetector(
      onTap: () => widget.onStatusChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1E3A8A) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF6B7280),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String value, String label) {
    final isSelected = widget.selectedCategory == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) => widget.onCategoryChanged(value),
      selectedColor: const Color(0xFFFF6B35).withOpacity(0.2),
      checkmarkColor: const Color(0xFFFF6B35),
      labelStyle: TextStyle(
        color: isSelected ? const Color(0xFFFF6B35) : const Color(0xFF6B7280),
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }
}