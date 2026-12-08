import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/data/sample_courses_data.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';

/// Flutter widget version of `app/screens/student-results.html`.
class StudentResultsScreen extends StatefulWidget {
  const StudentResultsScreen({super.key});

  @override
  State<StudentResultsScreen> createState() => _StudentResultsScreenState();
}

class _StudentResultsScreenState extends State<StudentResultsScreen> {
  final _searchCtrl = TextEditingController();
  String _search = '';
  String _statusFilter = ''; // '', 'published', 'pending'
  final Set<String> _expanded = {'ielts'};

  static const _ieltsComponents = [
    ('Listening', 60),
    ('Reading', 50),
    ('Writing', 70),
    ('Speaking', 70),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<CourseModel> get _filtered {
    final q = _search.trim().toLowerCase();
    return SampleCoursesData.enrolledCourses
        .where((c) {
          final hasResult = c.id == 'ielts';
          final matchesQ =
              q.isEmpty ||
              c.name.toLowerCase().contains(q) ||
              c.roll.toLowerCase().contains(q);
          final matchesS =
              _statusFilter.isEmpty ||
              (_statusFilter == 'published' ? hasResult : !hasResult);
          return matchesQ && matchesS;
        })
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final filtered = _filtered;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(title: 'Results', showBack: true),
      body: BrandAmbientBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          children: [
            Text(
              'COURSE-WISE RESULTS',
              style: p.style(
                10.5,
                w: FontWeight.w700,
                color: p.primary,
                spacing: 1.1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Results & progress',
              style: p.style(26, w: FontWeight.w700, spacing: -0.6),
            ),
            const SizedBox(height: 4),
            Text(
              'Your course results and assessment feedback, in one place.',
              style: p.style(13.5, color: p.muted),
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.9,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _ResultStat(
                  label: 'Enrolled courses',
                  value: '05',
                  note: 'Active registrations',
                ),
                _ResultStat(
                  label: 'Results available',
                  value: '01',
                  note: 'Published assessment',
                  color: StatusColors.success,
                ),
                _ResultStat(
                  label: 'Awaiting results',
                  value: '04',
                  note: 'Not recorded yet',
                ),
                _ResultStat(
                  label: 'IELTS overall band',
                  value: '6.5',
                  note: 'Latest recorded result',
                  color: p.primary,
                ),
              ],
            ),
            const SizedBox(height: 18),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: p.card(radius: 18, shadow: false),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: _searchCtrl,
                      onChanged: (v) => setState(() => _search = v),
                      style: p.style(14),
                      decoration: InputDecoration(
                        hintText: 'Course or roll no.',
                        prefixIcon: Icon(Icons.search_rounded, color: p.muted),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: DropdownButtonFormField<String>(
                      key: ValueKey(_statusFilter),
                      isExpanded: true,
                      initialValue: _statusFilter.isEmpty
                          ? null
                          : _statusFilter,
                      dropdownColor: p.surface,
                      hint: Text(
                        'All results',
                        style: p.style(13, color: p.muted),
                      ),
                      items: const [
                        DropdownMenuItem(value: '', child: Text('All')),
                        DropdownMenuItem(
                          value: 'published',
                          child: Text('Published'),
                        ),
                        DropdownMenuItem(
                          value: 'pending',
                          child: Text('Awaiting'),
                        ),
                      ],
                      onChanged: (v) => setState(() => _statusFilter = v ?? ''),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            ...filtered.map((c) {
              final published = c.id == 'ielts';
              final isOpen = _expanded.contains(c.id);
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: p.card(radius: 18, shadow: true),
                child: Column(
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => setState(() {
                        if (isOpen) {
                          _expanded.remove(c.id);
                        } else {
                          _expanded.add(c.id);
                        }
                      }),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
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
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    (published ? StatusColors.success : p.muted)
                                        .withAlpha(28),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                published ? 'Published' : 'Awaiting',
                                style: p.style(
                                  11,
                                  w: FontWeight.w700,
                                  color: published
                                      ? StatusColors.success
                                      : p.muted,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(
                              isOpen
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              color: p.muted,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (isOpen) ...[
                      Divider(height: 1, color: p.border),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: published
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'IELTS course assessment',
                                          style: p.style(
                                            14.5,
                                            w: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '11 Feb 2026 · Online',
                                        style: p.style(11.5, color: p.muted),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      gradient: p.gradient,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'OVERALL BAND',
                                              style: p.style(
                                                10,
                                                w: FontWeight.w700,
                                                color: p.onPrimary.withAlpha(
                                                  200,
                                                ),
                                                spacing: 0.9,
                                              ),
                                            ),
                                            Text(
                                              'Recorded IELTS result',
                                              style: p.style(
                                                12.5,
                                                color: p.onPrimary,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          '6.5',
                                          style: p.style(
                                            30,
                                            w: FontWeight.w800,
                                            color: p.onPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Component scores',
                                    style: p.style(13, w: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 8),
                                  GridView.count(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 8,
                                    crossAxisSpacing: 8,
                                    childAspectRatio: 2.3,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    children: _ieltsComponents
                                        .map(
                                          (item) => Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              color: p.primarySoft,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                color: p.border,
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  item.$1,
                                                  style: p.style(12.5),
                                                ),
                                                Text(
                                                  '${item.$2}',
                                                  style: p.style(
                                                    15,
                                                    w: FontWeight.w800,
                                                    color: p.primary,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ],
                              )
                            : Row(
                                children: [
                                  Icon(
                                    Icons.schedule_rounded,
                                    size: 20,
                                    color: p.muted,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'No result recorded yet. Your result will appear here once published.',
                                      style: p.style(12.5, color: p.muted),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ],
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _ResultStat extends StatelessWidget {
  const _ResultStat({
    required this.label,
    required this.value,
    required this.note,
    this.color,
  });

  final String label;
  final String value;
  final String note;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: p.card(radius: 16, shadow: false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: p.style(11, color: p.muted),
          ),
          Text(
            value,
            style: p.style(20, w: FontWeight.w800, color: color ?? p.text),
          ),
          Text(
            note,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: p.style(10.5, color: p.muted),
          ),
        ],
      ),
    );
  }
}
