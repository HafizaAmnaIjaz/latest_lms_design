import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/data/sample_courses_data.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';

/// Flutter widget version of `app/screens/student-progress.html`.
class StudentProgressScreen extends StatefulWidget {
  const StudentProgressScreen({super.key});

  @override
  State<StudentProgressScreen> createState() => _StudentProgressScreenState();
}

class _StudentProgressScreenState extends State<StudentProgressScreen> {
  int _tabIndex = 0; // 0 = Quizzes, 1 = Progressive assessment, 2 = Attendance
  final _searchCtrl = TextEditingController();
  String _search = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<CourseModel> get _filtered {
    final q = _search.trim().toLowerCase();
    return SampleCoursesData.enrolledCourses
        .where(
          (c) =>
              q.isEmpty ||
              c.name.toLowerCase().contains(q) ||
              c.roll.toLowerCase().contains(q),
        )
        .toList(growable: false);
  }

  void _openDetailSheet(CourseModel course) {
    final p = context.p;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final sp = ctx.p;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'COURSE PROGRESS',
                style: sp.style(
                  10.5,
                  w: FontWeight.w700,
                  color: sp.primary,
                  spacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${course.name} · Progress',
                style: sp.style(20, w: FontWeight.w700),
              ),
              Text(
                'Roll number · ${course.roll}',
                style: sp.style(12.5, color: sp.muted),
              ),
              const SizedBox(height: 14),
              ...course.modules.map(
                (mod) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: sp.card(radius: 14, shadow: false),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            mod.title,
                            style: sp.style(14.5, w: FontWeight.w700),
                          ),
                          Text(
                            '${mod.lessons.length} lessons',
                            style: sp.style(12, color: sp.muted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: course.progressPercent / 100,
                          minHeight: 6,
                          backgroundColor: sp.chip,
                          valueColor: AlwaysStoppedAnimation<Color>(sp.primary),
                        ),
                      ),
                    ],
                  ),
                ),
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

    final metrics = switch (_tabIndex) {
      0 => const [
        ('Question coverage', '54%', '7 of 13 unique questions'),
        ('Remaining', '06', 'Available to practise'),
        ('Total attempts', '03', 'Includes saved attempts'),
        ('Awaiting review', '00', 'Short answers graded'),
      ],
      1 => const [
        ('Assessments attempted', '38%', '3 of 8 configured tests'),
        ('Not yet attempted', '05', 'Upcoming & pending'),
        ('Total attempts', '03', 'Sample historical results'),
        ('Awaiting review', '01', 'Provisional short answers'),
      ],
      _ => const [
        ('Overall attendance', '75%', '3 of 4 sessions attended'),
        ('Recorded sessions', '04', 'Across enrolled courses'),
        ('Present', '03', 'Sessions attended'),
        ('Absent', '01', 'Recorded sessions missed'),
      ],
    };

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(title: 'Course progress', showBack: true),
      body: BrandAmbientBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          children: [
            Text(
              'ACROSS ENROLLED COURSES',
              style: p.style(
                10.5,
                w: FontWeight.w700,
                color: p.primary,
                spacing: 1.1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Course progress',
              style: p.style(26, w: FontWeight.w700, spacing: -0.6),
            ),
            const SizedBox(height: 4),
            Text(
              'Your practice, assessments and class participation in one view.',
              style: p.style(13.5, color: p.muted),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(4),
              decoration: p.card(radius: 14, shadow: false),
              child: Row(
                children: [
                  Expanded(
                    child: _ProgTab(
                      label: 'Quizzes',
                      selected: _tabIndex == 0,
                      onTap: () => setState(() => _tabIndex = 0),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _ProgTab(
                      label: 'Assessments',
                      selected: _tabIndex == 1,
                      onTap: () => setState(() => _tabIndex = 1),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _ProgTab(
                      label: 'Attendance',
                      selected: _tabIndex == 2,
                      onTap: () => setState(() => _tabIndex = 2),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.85,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: metrics
                  .map(
                    (m) => Container(
                      padding: const EdgeInsets.all(12),
                      decoration: p.card(radius: 16, shadow: false),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            m.$1,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: p.style(11, color: p.muted),
                          ),
                          Text(
                            m.$2,
                            style: p.style(
                              20,
                              w: FontWeight.w800,
                              color: p.primary,
                            ),
                          ),
                          Text(
                            m.$3,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: p.style(10, color: p.muted),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _search = v),
              style: p.style(14),
              decoration: InputDecoration(
                hintText: 'Search course or roll number',
                prefixIcon: Icon(Icons.search_rounded, color: p.muted),
              ),
            ),
            const SizedBox(height: 14),

            ...filtered.map((c) {
              final rate = _tabIndex == 2
                  ? (c.id == 'elementary'
                        ? 100
                        : c.id == 'ielts'
                        ? 50
                        : c.id == 'web'
                        ? 100
                        : null)
                  : (c.id == 'ielts'
                        ? c.progressPercent
                        : (c.completedLessons > 0 ? c.progressPercent : null));

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: p.card(radius: 18, shadow: true),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => _openDetailSheet(c),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    c.name,
                                    style: p.style(16, w: FontWeight.w700),
                                  ),
                                  Text(
                                    'Roll number · ${c.roll}',
                                    style: p.style(12, color: p.muted),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              rate == null ? '—' : '$rate%',
                              style: p.style(
                                16,
                                w: FontWeight.w800,
                                color: rate == null ? p.muted : p.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: (rate ?? 0) / 100,
                            minHeight: 7,
                            backgroundColor: p.chip,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              p.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${c.completedLessons} / ${c.totalLessons} lessons',
                              style: p.style(12, color: p.muted),
                            ),
                            Text(
                              'View details ↗',
                              style: p.style(
                                12.5,
                                w: FontWeight.w600,
                                color: p.buttonText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _ProgTab extends StatelessWidget {
  const _ProgTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Material(
      color: selected ? p.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: p.style(
              12,
              w: FontWeight.w600,
              color: selected ? p.onPrimary : p.muted,
            ),
          ),
        ),
      ),
    );
  }
}
