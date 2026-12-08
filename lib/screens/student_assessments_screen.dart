import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';

class _AssessmentTest {
  const _AssessmentTest({
    required this.id,
    required this.course,
    required this.module,
    required this.title,
    required this.questions,
    required this.state,
    required this.date,
    required this.time,
    required this.minutes,
  });

  final String id;
  final String course;
  final String module;
  final String title;
  final int questions;
  final String state;
  final String date;
  final String time;
  final int minutes;
}

class _PracticeQuestion {
  const _PracticeQuestion({
    required this.id,
    required this.type,
    required this.question,
    required this.marks,
    this.options,
    this.correct,
    this.answer,
    this.wordBank,
    required this.explanation,
  });

  final String id;
  final String type;
  final String question;
  final int marks;
  final List<String>? options;
  final List<int>? correct;
  final String? answer;
  final List<String>? wordBank;
  final String explanation;
}

class _AttemptSummary {
  const _AttemptSummary({
    required this.title,
    required this.course,
    required this.date,
    required this.score,
    required this.total,
    required this.provisional,
  });

  final String title;
  final String course;
  final String date;
  final int score;
  final int total;
  final bool provisional;

  double get percent => total == 0 ? 0 : (score / total) * 100;
}

/// Flutter widget version of `app/screens/student-assessments.html`.
class StudentAssessmentsScreen extends StatefulWidget {
  const StudentAssessmentsScreen({super.key});

  @override
  State<StudentAssessmentsScreen> createState() =>
      _StudentAssessmentsScreenState();
}

class _StudentAssessmentsScreenState extends State<StudentAssessmentsScreen> {
  int _tabIndex = 0; // 0 = tests, 1 = history
  String _stateFilter = 'All';

  final List<_AssessmentTest> _tests = const [
    _AssessmentTest(
      id: 'ielts-available',
      course: 'IELTS',
      module: 'Whole course',
      title: 'Mixed-skills assessment',
      questions: 8,
      state: 'Available today',
      date: 'Today',
      time: 'Available now',
      minutes: 8,
    ),
    _AssessmentTest(
      id: 'ielts-upcoming',
      course: 'IELTS',
      module: 'Listening',
      title: 'Listening assessment',
      questions: 10,
      state: 'Upcoming',
      date: '13 Nov 2026',
      time: '10:00 AM',
      minutes: 20,
    ),
    _AssessmentTest(
      id: 'problem',
      course: 'Advanced Problem Solving',
      module: 'Whole course',
      title: 'Course assessment test',
      questions: 1,
      state: 'Pending schedule',
      date: 'Not scheduled',
      time: 'To be announced',
      minutes: 5,
    ),
    _AssessmentTest(
      id: 'ielts-course',
      course: 'IELTS',
      module: 'Whole course',
      title: 'Course assessment test',
      questions: 12,
      state: 'Closed',
      date: '30 Oct 2026',
      time: '06:00 PM',
      minutes: 30,
    ),
    _AssessmentTest(
      id: 'programming',
      course: 'Web Development',
      module: 'Programming',
      title: 'Programming assessment',
      questions: 3,
      state: 'Pending schedule',
      date: 'Not scheduled',
      time: 'To be announced',
      minutes: 15,
    ),
  ];

  final List<_AttemptSummary> _history = [
    const _AttemptSummary(
      title: 'Reading assessment',
      course: 'IELTS',
      date: '05 Nov 2026 · 12:11 PKT',
      score: 1,
      total: 2,
      provisional: false,
    ),
    const _AttemptSummary(
      title: 'Course assessment test',
      course: 'IELTS',
      date: '30 Oct 2026 · 18:41 PKT',
      score: 5,
      total: 12,
      provisional: false,
    ),
    const _AttemptSummary(
      title: 'Writing assessment',
      course: 'IELTS',
      date: '29 Oct 2026 · 13:20 PKT',
      score: 6,
      total: 11,
      provisional: true,
    ),
  ];

  static const _practiceQuestions = [
    _PracticeQuestion(
      id: 'p1',
      type: 'Single choice',
      question: 'Which strategy locates a specific name in a passage?',
      options: ['Scanning', 'Skimming', 'Summarising'],
      correct: [0],
      marks: 2,
      explanation: 'Scanning helps locate a particular fact or keyword.',
    ),
    _PracticeQuestion(
      id: 'p2',
      type: 'Multiple choice',
      question: 'Choose the TWO semantic HTML elements.',
      options: ['<main>', '<nav>', '<div>', '<span>'],
      correct: [0, 1],
      marks: 2,
      explanation: '<main> and <nav> describe the purpose of their content.',
    ),
    _PracticeQuestion(
      id: 'p3',
      type: 'True / false',
      question: 'A coherent paragraph connects its ideas logically.',
      options: ['True', 'False'],
      correct: [0],
      marks: 2,
      explanation: 'Coherence makes ideas clear and connected.',
    ),
    _PracticeQuestion(
      id: 'p4',
      type: 'Fill in the blanks',
      question: 'Employers have a ___ duty to protect worker safety.',
      wordBank: ['financial', 'moral', 'legal'],
      answer: 'legal',
      marks: 2,
      explanation: 'Employers have a legal duty to protect worker safety.',
    ),
  ];

  Color _stateColor(AppPalette p, String state) {
    switch (state) {
      case 'Available today':
        return StatusColors.success;
      case 'Upcoming':
        return p.primary;
      case 'Closed':
        return StatusColors.danger;
      default:
        return StatusColors.warning;
    }
  }

  void _openTestDetail(_AssessmentTest t) {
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
        final color = _stateColor(sp, t.state);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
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
                '${t.course} / ${t.module}'.toUpperCase(),
                style: sp.style(
                  10.5,
                  w: FontWeight.w700,
                  color: sp.primary,
                  spacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(t.title, style: sp.style(22, w: FontWeight.w700)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color.withAlpha(28),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  t.state,
                  style: sp.style(11.5, w: FontWeight.w700, color: color),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: sp.primarySoft,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: sp.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'DATE',
                            style: sp.style(
                              10,
                              color: sp.muted,
                              w: FontWeight.w700,
                            ),
                          ),
                          Text(
                            t.date,
                            style: sp.style(13.5, w: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'TIME · PKT',
                            style: sp.style(
                              10,
                              color: sp.muted,
                              w: FontWeight.w700,
                            ),
                          ),
                          Text(
                            t.time,
                            style: sp.style(13.5, w: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _FactMini(
                      label: 'Questions',
                      value: '${t.questions}',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FactMini(
                      label: 'Duration',
                      value: '${t.minutes} min',
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: _FactMini(label: 'Pass mark', value: '50%'),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              if (t.state == 'Available today')
                BrandPrimaryButton(
                  label: 'Start test →',
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _openPracticeRunner(title: '${t.course} · ${t.title}');
                  },
                )
              else
                BrandSecondaryButton(
                  label: 'Try practice preview ↗',
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _openPracticeRunner(title: 'Mixed-skills practice');
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  void _openPracticeRunner({required String title}) {
    final p = context.p;
    int qIndex = 0;
    final selectedMap = <String, Set<int>>{};
    final textMap = <String, String>{};

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) {
          final sp = ctx.p;
          final q = _practiceQuestions[qIndex];
          final chosen = selectedMap[q.id] ?? <int>{};
          final textAnswer = textMap[q.id] ?? '';

          return Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              16,
              20,
              MediaQuery.of(ctx).viewInsets.bottom + 24,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: sp.style(
                            14,
                            w: FontWeight.w700,
                            color: sp.primary,
                          ),
                        ),
                      ),
                      Text(
                        'Question ${qIndex + 1} / ${_practiceQuestions.length}',
                        style: sp.style(
                          12,
                          w: FontWeight.w600,
                          color: sp.muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${q.type} · ${q.marks} marks',
                    style: sp.style(11.5, w: FontWeight.w600, color: sp.muted),
                  ),
                  const SizedBox(height: 6),
                  Text(q.question, style: sp.style(17, w: FontWeight.w700)),
                  const SizedBox(height: 14),
                  if (q.options != null)
                    ...List.generate(q.options!.length, (i) {
                      final isSelected = chosen.contains(i);
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? sp.primarySoft : sp.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? sp.primary : sp.border,
                            width: isSelected ? 1.5 : 1,
                          ),
                        ),
                        child: ListTile(
                          dense: true,
                          leading: Icon(
                            q.type == 'Multiple choice'
                                ? (isSelected
                                      ? Icons.check_box_rounded
                                      : Icons.check_box_outline_blank_rounded)
                                : (isSelected
                                      ? Icons.radio_button_checked_rounded
                                      : Icons.radio_button_off_rounded),
                            color: isSelected ? sp.primary : sp.muted,
                          ),
                          title: Text(q.options![i], style: sp.style(14)),
                          onTap: () => setModal(() {
                            final set = selectedMap.putIfAbsent(q.id, () => {});
                            if (q.type == 'Multiple choice') {
                              if (!set.add(i)) set.remove(i);
                            } else {
                              set
                                ..clear()
                                ..add(i);
                            }
                          }),
                        ),
                      );
                    })
                  else ...[
                    TextFormField(
                      key: ValueKey('blank_${q.id}_$textAnswer'),
                      initialValue: textAnswer,
                      onChanged: (v) => textMap[q.id] = v,
                      decoration: const InputDecoration(
                        labelText: 'Missing word',
                      ),
                    ),
                    if (q.wordBank != null) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: q.wordBank!
                            .map(
                              (word) => ActionChip(
                                label: Text(word),
                                backgroundColor: sp.primarySoft,
                                side: BorderSide(color: sp.border),
                                onPressed: () =>
                                    setModal(() => textMap[q.id] = word),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: BrandSecondaryButton(
                          label: '← Previous',
                          onPressed: qIndex == 0
                              ? null
                              : () => setModal(() => qIndex--),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: qIndex < _practiceQuestions.length - 1
                            ? BrandPrimaryButton(
                                label: 'Next →',
                                onPressed: () => setModal(() => qIndex++),
                              )
                            : BrandPrimaryButton(
                                label: 'Submit attempt',
                                onPressed: () {
                                  int earned = 0;
                                  int total = 0;
                                  for (final item in _practiceQuestions) {
                                    total += item.marks;
                                    if (item.correct != null) {
                                      final c = selectedMap[item.id] ?? {};
                                      if (c.length == item.correct!.length &&
                                          item.correct!.every(c.contains)) {
                                        earned += item.marks;
                                      }
                                    } else if (item.answer != null) {
                                      final ans = (textMap[item.id] ?? '')
                                          .trim()
                                          .toLowerCase();
                                      if (ans == item.answer!.toLowerCase()) {
                                        earned += item.marks;
                                      }
                                    }
                                  }
                                  setState(() {
                                    _history.insert(
                                      0,
                                      _AttemptSummary(
                                        title: title,
                                        course: 'Practice preview',
                                        date: 'Just now',
                                        score: earned,
                                        total: total,
                                        provisional: false,
                                      ),
                                    );
                                    _tabIndex = 1;
                                  });
                                  Navigator.of(ctx).pop();
                                },
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final filters = [
      'All',
      'Available today',
      'Upcoming',
      'Pending schedule',
      'Closed',
    ];
    final filtered = _tests
        .where((t) => _stateFilter == 'All' || t.state == _stateFilter)
        .toList(growable: false);

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(
        title: 'Assessment tests',
        showBack: true,
      ),
      body: BrandAmbientBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Assessment tests',
                        style: p.style(26, w: FontWeight.w700, spacing: -0.6),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Your scheduled tests, previous attempts and result reviews.',
                        style: p.style(13.5, color: p.muted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () =>
                      _openPracticeRunner(title: 'Mixed-skills practice'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  child: const Text('Practice ↗'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Tabs
            Container(
              padding: const EdgeInsets.all(4),
              decoration: p.card(radius: 14, shadow: false),
              child: Row(
                children: [
                  Expanded(
                    child: _TabPill(
                      label: 'Assessment tests (${_tests.length})',
                      selected: _tabIndex == 0,
                      onTap: () => setState(() => _tabIndex = 0),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _TabPill(
                      label: 'Previous results (${_history.length})',
                      selected: _tabIndex == 1,
                      onTap: () => setState(() => _tabIndex = 1),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            if (_tabIndex == 0) ...[
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final f = filters[i];
                    final selected = _stateFilter == f;
                    return ChoiceChip(
                      label: Text(
                        f == 'Available today'
                            ? 'Available'
                            : f == 'Pending schedule'
                            ? 'Pending'
                            : f,
                      ),
                      selected: selected,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _stateFilter = f),
                      backgroundColor: p.surface,
                      selectedColor: p.primarySoft,
                      side: BorderSide(color: selected ? p.primary : p.border),
                      labelStyle: p.style(
                        12,
                        w: selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? p.primary : p.muted,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              ...filtered.map((t) {
                final color = _stateColor(p, t.state);
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: p.card(radius: 18, shadow: true),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => _openTestDetail(t),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  t.course.toUpperCase(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: p.style(
                                    10.5,
                                    w: FontWeight.w700,
                                    color: p.primary,
                                    spacing: 0.9,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: color.withAlpha(28),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  t.state,
                                  style: p.style(
                                    11,
                                    w: FontWeight.w700,
                                    color: color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            t.title,
                            style: p.style(16.5, w: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${t.module} · ${t.questions} questions · ${t.minutes} min',
                            style: p.style(12.5, color: p.muted),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${t.date} · ${t.time}',
                                style: p.style(12, color: p.muted),
                              ),
                              Text(
                                'Details ↗',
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
            ] else ...[
              ..._history.map((a) {
                final passed = a.percent >= 50;
                final badgeColor = a.provisional
                    ? StatusColors.warning
                    : passed
                    ? StatusColors.success
                    : StatusColors.danger;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: p.card(radius: 18, shadow: false),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              a.title,
                              style: p.style(15.5, w: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${a.course} · ${a.date}',
                              style: p.style(12, color: p.muted),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: badgeColor.withAlpha(28),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                a.provisional
                                    ? 'Needs review'
                                    : passed
                                    ? 'Passed'
                                    : 'Below pass mark',
                                style: p.style(
                                  11,
                                  w: FontWeight.w700,
                                  color: badgeColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            a.provisional
                                ? 'Provisional'
                                : '${a.percent.toStringAsFixed(0)}%',
                            style: p.style(18, w: FontWeight.w800),
                          ),
                          Text(
                            '${a.score} / ${a.total} marks',
                            style: p.style(11.5, color: p.muted),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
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
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: p.style(
              12.5,
              w: FontWeight.w600,
              color: selected ? p.onPrimary : p.muted,
            ),
          ),
        ),
      ),
    );
  }
}

class _FactMini extends StatelessWidget {
  const _FactMini({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: p.card(radius: 12, shadow: false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: p.style(10.5, color: p.muted)),
          const SizedBox(height: 2),
          Text(value, style: p.style(13.5, w: FontWeight.w700)),
        ],
      ),
    );
  }
}
