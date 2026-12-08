import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/data/sample_courses_data.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_text_field.dart';

/// Flutter widget version of `app/screens/student-feedback.html`.
class StudentFeedbackScreen extends StatefulWidget {
  const StudentFeedbackScreen({super.key});

  @override
  State<StudentFeedbackScreen> createState() => _StudentFeedbackScreenState();
}

class _StudentFeedbackScreenState extends State<StudentFeedbackScreen> {
  int _tabIndex = 0; // 0 = Share feedback, 1 = Trainer feedback
  String? _selectedCourseId;

  final _likedCtrl = TextEditingController();
  final _improveCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final Map<int, int> _ratings = {};
  bool _submitted = false;

  static const _statements = [
    'Course content matches objectives and expectations',
    'Trainer demonstrated strong subject knowledge',
    'Training methodology and delivery style was effective',
    'Visual aids and training materials were helpful',
    'Interaction, queries and discussions were encouraged',
    'Duration, pace and scheduling were appropriate',
    'Overall, I am highly satisfied with this course',
  ];

  static const _trainerAreas = [
    ('Understanding of lesson objectives and content', 4),
    ('Communication and clarity of instruction', 2),
    ('Engagement and student participation', 3),
    ('Feedback and assessment support', 4),
    ('Knowledge and expertise of trainer', 4),
    ('Time management and organization', 5),
  ];

  @override
  void dispose() {
    _likedCtrl.dispose();
    _improveCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  CourseModel? get _selectedCourse {
    if (_selectedCourseId == null) return null;
    for (final c in SampleCoursesData.enrolledCourses) {
      if (c.id == _selectedCourseId) return c;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final course = _selectedCourse;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(title: 'Feedback', showBack: true),
      body: BrandAmbientBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          children: [
            Text(
              'Feedback',
              style: p.style(26, w: FontWeight.w700, spacing: -0.6),
            ),
            const SizedBox(height: 4),
            Text(
              'Share your learning experience or review trainer feedback.',
              style: p.style(13.5, color: p.muted),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(4),
              decoration: p.card(radius: 14, shadow: false),
              child: Row(
                children: [
                  Expanded(
                    child: _ModeTab(
                      label: 'Share feedback',
                      selected: _tabIndex == 0,
                      onTap: () => setState(() {
                        _tabIndex = 0;
                        _submitted = false;
                      }),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _ModeTab(
                      label: 'Trainer feedback',
                      selected: _tabIndex == 1,
                      onTap: () => setState(() => _tabIndex = 1),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: p.card(radius: 20, shadow: true),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _tabIndex == 0
                        ? 'Course & trainer evaluation'
                        : 'Trainer Feedback Response',
                    style: p.style(18, w: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Text('Course', style: p.style(12, w: FontWeight.w600)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    isExpanded: true,
                    initialValue: _selectedCourseId,
                    dropdownColor: p.surface,
                    hint: Text(
                      'Select enrolled course',
                      style: p.style(14, color: p.muted),
                    ),
                    items: SampleCoursesData.enrolledCourses
                        .map(
                          (c) => DropdownMenuItem(
                            value: c.id,
                            child: Text(c.name),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() {
                      _selectedCourseId = v;
                      _submitted = false;
                    }),
                  ),

                  if (_tabIndex == 0) ...[
                    if (course != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: p.primarySoft,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: p.border),
                        ),
                        child: Text(
                          'Trainer: ${course.trainer}',
                          style: p.style(
                            13.5,
                            w: FontWeight.w600,
                            color: p.primary,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    Text(
                      'Course ratings',
                      style: p.style(15, w: FontWeight.w700),
                    ),
                    Text(
                      '1 = Poor · 5 = Excellent',
                      style: p.style(12, color: p.muted),
                    ),
                    const SizedBox(height: 10),
                    ...List.generate(_statements.length, (i) {
                      final selectedScore = _ratings[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: p.card(radius: 14, shadow: false),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _statements[i],
                              style: p.style(13, w: FontWeight.w600),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(5, (s) {
                                final score = s + 1;
                                final active = selectedScore == score;
                                return Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 3,
                                    ),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () =>
                                          setState(() => _ratings[i] = score),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: active ? p.primary : p.bg,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color: active
                                                ? p.primary
                                                : p.border,
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          '$score',
                                          style: p.style(
                                            13,
                                            w: FontWeight.w700,
                                            color: active
                                                ? p.onPrimary
                                                : p.text,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    BrandTextField(
                      controller: _likedCtrl,
                      label: 'What did you like most about the course?',
                      hint: 'Share your highlights…',
                    ),
                    const SizedBox(height: 12),
                    BrandTextField(
                      controller: _improveCtrl,
                      label: 'What aspects could be improved?',
                      hint: 'Your suggestions…',
                    ),
                    const SizedBox(height: 12),
                    BrandTextField(
                      controller: _notesCtrl,
                      label: 'Additional comments (optional)',
                      hint: 'Anything else to share…',
                    ),
                    if (_submitted) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: StatusColors.success.withAlpha(24),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: StatusColors.success.withAlpha(90),
                          ),
                        ),
                        child: Text(
                          'Thank you! Your feedback has been saved.',
                          style: p.style(13, w: FontWeight.w600),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    BrandPrimaryButton(
                      label: 'Submit feedback',
                      onPressed: course == null
                          ? null
                          : () {
                              setState(() {
                                _submitted = true;
                                _likedCtrl.clear();
                                _improveCtrl.clear();
                                _notesCtrl.clear();
                                _ratings.clear();
                              });
                            },
                    ),
                  ] else ...[
                    const SizedBox(height: 16),
                    if (course == null)
                      Text(
                        'Select an enrolled course above to view your trainer’s evaluation.',
                        style: p.style(13, color: p.muted),
                      )
                    else if (course.id == 'ielts') ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: p.primarySoft,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: p.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Course date',
                                    style: p.style(11, color: p.muted),
                                  ),
                                  Text(
                                    '04 Feb 2026',
                                    style: p.style(13.5, w: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Trainer name',
                                    style: p.style(11, color: p.muted),
                                  ),
                                  Text(
                                    'Muhammad Khalid',
                                    style: p.style(13.5, w: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Trainer ratings (1 to 5)',
                        style: p.style(15, w: FontWeight.w700),
                      ),
                      const SizedBox(height: 10),
                      ..._trainerAreas.map(
                        (area) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      area.$1,
                                      style: p.style(12.5, w: FontWeight.w500),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${area.$2}/5',
                                    style: p.style(
                                      12.5,
                                      w: FontWeight.w700,
                                      color: p.primary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: area.$2 / 5,
                                  minHeight: 7,
                                  backgroundColor: p.chip,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    p.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _EvaluationNote(
                        title: 'Strengths',
                        body: 'Consistent class participation and clear spoken responses.',
                      ),
                      const SizedBox(height: 8),
                      _EvaluationNote(
                        title: 'Recommended next step',
                        body: 'Focus on timed reading inference drills before the next mock.',
                      ),
                    ] else if (course.id == 'elementary') ...[
                      _EvaluationNote(
                        title: 'What went well',
                        body: 'Your typing accuracy improved during the 50 WPM exercises.',
                      ),
                      const SizedBox(height: 8),
                      _EvaluationNote(
                        title: 'Recommended next step',
                        body: 'Practise for 10 minutes at 50 WPM. Once you maintain 95% accuracy, move to 60 WPM.',
                      ),
                    ] else
                      Text(
                        'No trainer feedback response recorded for ${course.name} yet.',
                        style: p.style(13, color: p.muted),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeTab extends StatelessWidget {
  const _ModeTab({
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
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: p.style(
              13,
              w: FontWeight.w600,
              color: selected ? p.onPrimary : p.muted,
            ),
          ),
        ),
      ),
    );
  }
}

class _EvaluationNote extends StatelessWidget {
  const _EvaluationNote({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: p.primarySoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: p.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: p.style(11.5, w: FontWeight.w700, color: p.primary),
          ),
          const SizedBox(height: 3),
          Text(body, style: p.style(13)),
        ],
      ),
    );
  }
}
