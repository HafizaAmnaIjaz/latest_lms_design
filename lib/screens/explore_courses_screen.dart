import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/data/sample_courses_data.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_course_card.dart';

/// Flutter widget version of `app/screens/app-explore.html` & `app-explore-after-login.html`.
class ExploreCoursesScreen extends StatefulWidget {
  const ExploreCoursesScreen({
    super.key,
    required this.onSelectCourse,
    this.onLoginTap,
    this.isLoggedIn = false,
  });

  final ValueChanged<CourseModel> onSelectCourse;
  final VoidCallback? onLoginTap;
  final bool isLoggedIn;

  @override
  State<ExploreCoursesScreen> createState() => _ExploreCoursesScreenState();
}

class _ExploreCoursesScreenState extends State<ExploreCoursesScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _selectedCategory = 'All courses';
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<CourseModel> get _filteredCourses {
    final q = _query.trim().toLowerCase();
    return SampleCoursesData.allCourses
        .where((c) {
          final matchesCategory =
              _selectedCategory == 'All courses' ||
              c.category == _selectedCategory;
          final matchesSearch =
              q.isEmpty ||
              c.name.toLowerCase().contains(q) ||
              c.trainer.toLowerCase().contains(q) ||
              c.category.toLowerCase().contains(q);
          return matchesCategory && matchesSearch;
        })
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final filtered = _filteredCourses;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: BrandPublicHeader(
        title: widget.isLoggedIn ? 'Explore more courses' : 'Courses',
        showBack: true,
        actionLabel: widget.isLoggedIn ? null : 'Log in',
        onActionTap: widget.onLoginTap,
      ),
      body: BrandAmbientBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 36),
              children: [
                Text(
                  widget.isLoggedIn
                      ? 'EXPAND YOUR LEARNING'
                      : 'FIND YOUR NEXT CHAPTER',
                  style: p.style(
                    11,
                    w: FontWeight.w700,
                    color: p.primary,
                    spacing: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Explore courses',
                  style: p.style(30, w: FontWeight.w700, spacing: -0.9),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.isLoggedIn
                      ? 'Browse additional courses and request enrollment anytime.'
                      : 'Browse the details before you sign up.',
                  style: p.style(14, color: p.muted, height: 1.55),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _query = v),
                  style: p.style(15),
                  decoration: InputDecoration(
                    hintText: 'Search courses or trainers',
                    prefixIcon: Icon(Icons.search_rounded, color: p.muted),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.close_rounded, color: p.muted),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: SampleCoursesData.publicCategories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category =
                          SampleCoursesData.publicCategories[index];
                      final selected = _selectedCategory == category;
                      return ChoiceChip(
                        label: Text(
                          SampleCoursesData.categoryPillLabel(category),
                        ),
                        selected: selected,
                        showCheckmark: false,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                        backgroundColor: p.surface,
                        selectedColor: p.primarySoft,
                        side: BorderSide(
                          color: selected ? p.primary.withAlpha(76) : p.border,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            widget.isLoggedIn ? 999 : 10,
                          ),
                        ),
                        labelStyle: p.style(
                          12.5,
                          w: selected ? FontWeight.w600 : FontWeight.w500,
                          color: selected ? p.primary : p.muted,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Available courses',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: p.style(17, w: FontWeight.w700, spacing: -0.3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${filtered.length} ${filtered.length == 1 ? 'course' : 'courses'}',
                      style: p.style(12, color: p.muted),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                if (filtered.isEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: p.border),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 34,
                          color: p.muted,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'No matching courses',
                          style: p.style(18, w: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Try clearing your search or choosing another category.',
                          textAlign: TextAlign.center,
                          style: p.style(13, color: p.muted),
                        ),
                        const SizedBox(height: 16),
                        BrandSecondaryButton(
                          label: 'Reset filters',
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() {
                              _query = '';
                              _selectedCategory = 'All courses';
                            });
                          },
                        ),
                      ],
                    ),
                  )
                else
                  ...filtered.map(
                    (course) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: PublicCourseCard(
                        course: course,
                        showEnrolledBadge: widget.isLoggedIn,
                        onTap: () => widget.onSelectCourse(course),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
