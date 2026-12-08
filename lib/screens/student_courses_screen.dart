import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/data/sample_courses_data.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_course_card.dart';

/// Flutter widget version of `app/screens/student-courses.html`.
class StudentCoursesScreen extends StatefulWidget {
  const StudentCoursesScreen({super.key, required this.onExploreCoursesTap});

  final VoidCallback onExploreCoursesTap;

  @override
  State<StudentCoursesScreen> createState() => _StudentCoursesScreenState();
}

enum _CourseTab { all, progress, notStarted, completed }

class _StudentCoursesScreenState extends State<StudentCoursesScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  late List<CourseModel> _courses;

  _CourseTab _tab = _CourseTab.all;
  String _search = '';
  String _selectedCategory = '';

  @override
  void initState() {
    super.initState();
    _courses = SampleCoursesData.enrolledCourses;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  _CourseTab _stateOf(CourseModel c) {
    if (c.completedLessons >= c.totalLessons) return _CourseTab.completed;
    if (c.completedLessons > 0) return _CourseTab.progress;
    return _CourseTab.notStarted;
  }

  int _countFor(_CourseTab tab) {
    if (tab == _CourseTab.all) return _courses.length;
    return _courses.where((c) => _stateOf(c) == tab).length;
  }

  List<String> get _categories =>
      _courses.map((c) => c.category).toSet().toList(growable: false);

  List<CourseModel> get _filtered {
    final q = _search.trim().toLowerCase();
    return _courses
        .where((c) {
          final matchesTab = _tab == _CourseTab.all || _stateOf(c) == _tab;
          final matchesSearch =
              q.isEmpty ||
              c.name.toLowerCase().contains(q) ||
              c.trainer.toLowerCase().contains(q);
          final matchesCategory =
              _selectedCategory.isEmpty || c.category == _selectedCategory;
          return matchesTab && matchesSearch && matchesCategory;
        })
        .toList(growable: false);
  }

  void _resetFilters() {
    _searchCtrl.clear();
    setState(() {
      _tab = _CourseTab.all;
      _search = '';
      _selectedCategory = '';
    });
  }

  void _openCourseOutline(CourseModel course) {
    final p = context.p;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final sp = ctx.p;
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.72,
          minChildSize: 0.45,
          maxChildSize: 0.9,
          builder: (_, scrollCtrl) => ListView(
            controller: scrollCtrl,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: sp.border,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                course.category.toUpperCase(),
                style: sp.style(
                  10.5,
                  w: FontWeight.w700,
                  color: sp.primary,
                  spacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(course.name, style: sp.style(22, w: FontWeight.w700)),
              Text(
                'With ${course.trainer} · ${course.completedLessons}/${course.totalLessons} lessons',
                style: sp.style(13, color: sp.muted),
              ),
              const SizedBox(height: 16),
              ...course.modules.map(
                (mod) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: sp.card(radius: 14, shadow: false),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(mod.title, style: sp.style(15, w: FontWeight.w700)),
                      const SizedBox(height: 8),
                      ...mod.lessons.map(
                        (lesson) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Icon(
                                Icons.play_circle_outline_rounded,
                                size: 18,
                                color: sp.primary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  lesson,
                                  style: sp.style(13, color: sp.text),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              BrandPrimaryButton(
                label: 'Mark next lesson complete',
                onPressed: course.completedLessons >= course.totalLessons
                    ? null
                    : () {
                        setState(() {
                          _courses = _courses
                              .map(
                                (item) => item.id == course.id
                                    ? item.copyWith(
                                        completedLessons:
                                            item.completedLessons + 1,
                                      )
                                    : item,
                              )
                              .toList(growable: false);
                        });
                        Navigator.of(ctx).pop();
                      },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final filtered = _filtered;

    final tabs = const [
      (_CourseTab.all, 'All courses', 'Your learning library'),
      (_CourseTab.progress, 'In progress', 'Keep your momentum'),
      (_CourseTab.notStarted, 'Not started', 'Ready when you are'),
      (_CourseTab.completed, 'Completed', 'Your achievements'),
    ];

    return Scaffold(
      backgroundColor: p.bg,
      appBar: BrandPublicHeader(
        title: 'My courses',
        showBack: true,
        actionLabel: 'Explore',
        onActionTap: widget.onExploreCoursesTap,
      ),
      body: BrandAmbientBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 32),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'My courses',
                        style: p.style(26, w: FontWeight.w700, spacing: -0.6),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Your next chapter starts with one small step.',
                        style: p.style(13.5, color: p.muted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: widget.onExploreCoursesTap,
                  icon: Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: p.buttonText,
                  ),
                  label: const Text('Explore courses'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 4 summary filter cards
            GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: tabs.map((t) {
                final selected = _tab == t.$1;
                final count = _countFor(t.$1).toString().padLeft(2, '0');
                return Material(
                  color: selected ? p.primarySoft : p.surface,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    onTap: () => setState(() => _tab = t.$1),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: selected ? p.primary : p.border,
                          width: selected ? 1.5 : 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                t.$2,
                                style: p.style(
                                  12,
                                  w: FontWeight.w600,
                                  color: selected ? p.primary : p.muted,
                                ),
                              ),
                              Icon(
                                Icons.north_east_rounded,
                                size: 14,
                                color: selected ? p.primary : p.muted,
                              ),
                            ],
                          ),
                          Text(
                            count,
                            style: p.style(
                              20,
                              w: FontWeight.w800,
                              color: selected ? p.primary : p.text,
                            ),
                          ),
                          Text(
                            t.$3,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: p.style(10.5, color: p.muted),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Workspace filter card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: p.card(radius: 20, shadow: false),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MADE FOR YOUR NEXT CHAPTER',
                    style: p.style(
                      10,
                      w: FontWeight.w700,
                      color: p.primary,
                      spacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Enrolled courses (${_courses.length})',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: p.style(18, w: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${filtered.length} of ${_courses.length}',
                        style: p.style(12, color: p.muted),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _search = v),
                    style: p.style(14.5),
                    decoration: InputDecoration(
                      hintText: 'Find a course or trainer',
                      prefixIcon: Icon(Icons.search_rounded, color: p.muted),
                      suffixIcon: _search.isNotEmpty
                          ? IconButton(
                              icon: Icon(Icons.close_rounded, color: p.muted),
                              onPressed: () {
                                _searchCtrl.clear();
                                setState(() => _search = '');
                              },
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          key: ValueKey(_selectedCategory),
                          isExpanded: true,
                          initialValue: _selectedCategory.isEmpty
                              ? null
                              : _selectedCategory,
                          dropdownColor: p.surface,
                          style: p.style(13.5, w: FontWeight.w500),
                          hint: Text(
                            'All categories',
                            style: p.style(13.5, color: p.muted),
                          ),
                          items: [
                            const DropdownMenuItem<String>(
                              value: '',
                              child: Text('All categories'),
                            ),
                            ..._categories.map(
                              (cat) => DropdownMenuItem<String>(
                                value: cat,
                                child: Text(
                                  cat,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _selectedCategory = v ?? ''),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: _resetFilters,
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            if (filtered.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: p.card(radius: 18, shadow: false),
                child: Column(
                  children: [
                    Text(
                      'No matching courses',
                      style: p.style(17, w: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Try another category or search term.',
                      style: p.style(13, color: p.muted),
                    ),
                    const SizedBox(height: 14),
                    BrandSecondaryButton(
                      label: 'Clear filters',
                      onPressed: _resetFilters,
                    ),
                  ],
                ),
              )
            else
              ...filtered.map(
                (course) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: EnrolledCourseCard(
                    course: course,
                    onTap: () => _openCourseOutline(course),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
