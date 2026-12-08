import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_text_field.dart';

class _AssignmentRecord {
  const _AssignmentRecord({
    required this.id,
    required this.course,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.hasTaskBrief,
    this.submittedFile,
    this.submittedAt,
    this.note,
    this.score,
    this.feedback,
  });

  final String id;
  final String course;
  final String title;
  final String description;
  final String dueDate;
  final bool hasTaskBrief;
  final String? submittedFile;
  final String? submittedAt;
  final String? note;
  final int? score;
  final String? feedback;

  bool get isSubmitted => submittedFile != null;

  String get status {
    if (score != null) return 'Checked';
    if (isSubmitted) return 'Submitted';
    if (dueDate.isNotEmpty && dueDate.compareTo('2026-11-15') < 0) {
      return 'Overdue';
    }
    return 'Pending';
  }

  _AssignmentRecord copyWith({
    String? submittedFile,
    String? submittedAt,
    String? note,
  }) {
    return _AssignmentRecord(
      id: id,
      course: course,
      title: title,
      description: description,
      dueDate: dueDate,
      hasTaskBrief: hasTaskBrief,
      submittedFile: submittedFile ?? this.submittedFile,
      submittedAt: submittedAt ?? this.submittedAt,
      note: note ?? this.note,
      score: score,
      feedback: feedback,
    );
  }
}

/// Flutter widget version of `app/screens/student-assignments.html`.
class StudentAssignmentsScreen extends StatefulWidget {
  const StudentAssignmentsScreen({super.key});

  @override
  State<StudentAssignmentsScreen> createState() =>
      _StudentAssignmentsScreenState();
}

class _StudentAssignmentsScreenState extends State<StudentAssignmentsScreen> {
  final _searchCtrl = TextEditingController();
  String _search = '';
  String _courseFilter = '';
  String _statusFilter = '';

  late List<_AssignmentRecord> _rows;

  @override
  void initState() {
    super.initState();
    _rows = const [
      _AssignmentRecord(
        id: 'i1',
        course: 'IELTS',
        title: 'HTML template',
        description: 'Complete the attached template task.',
        dueDate: '2026-10-05',
        hasTaskBrief: true,
      ),
      _AssignmentRecord(
        id: 'i2',
        course: 'IELTS',
        title: 'HTML template',
        description:
            'Follow the assignment brief and submit your completed work.',
        dueDate: '',
        hasTaskBrief: true,
        submittedFile: 'sample-submission.txt',
        submittedAt: '06 Nov 2026',
        note: 'Sample submission · Awaiting trainer review.',
      ),
      _AssignmentRecord(
        id: 'i3',
        course: 'IELTS',
        title: '3rd assignment',
        description: 'Complete the third assignment from your trainer.',
        dueDate: '',
        hasTaskBrief: true,
      ),
      _AssignmentRecord(
        id: 'i4',
        course: 'IELTS',
        title: '38d assignment',
        description: 'Review the task instructions before submitting.',
        dueDate: '',
        hasTaskBrief: true,
        submittedFile: 'sample-work.txt',
        submittedAt: '07 Nov 2026',
        note: 'Sample submission · Awaiting trainer review.',
      ),
      _AssignmentRecord(
        id: 'i5',
        course: 'IELTS',
        title: 'Test',
        description: 'Complete the task described by your trainer.',
        dueDate: '',
        hasTaskBrief: false,
      ),
      _AssignmentRecord(
        id: 'w1',
        course: 'Web Development',
        title: 'HTML template',
        description: 'Build the page described in the attached brief.',
        dueDate: '2026-09-23',
        hasTaskBrief: true,
      ),
      _AssignmentRecord(
        id: 'w3',
        course: 'Web Development',
        title: 'First task',
        description: 'Complete and upload your first course task.',
        dueDate: '2027-05-19',
        hasTaskBrief: false,
      ),
      _AssignmentRecord(
        id: 'w4',
        course: 'Web Development',
        title: 'Create a layout page',
        description: 'Create the layout described in the attached brief.',
        dueDate: '2026-12-21',
        hasTaskBrief: true,
      ),
      _AssignmentRecord(
        id: 'w6',
        course: 'Web Development',
        title: 'Create HTML page',
        description: 'Build and submit an HTML page following the brief.',
        dueDate: '2026-10-30',
        hasTaskBrief: true,
      ),
      _AssignmentRecord(
        id: 'w7',
        course: 'Web Development',
        title: '4th assignment',
        description: 'Complete the fourth course assignment.',
        dueDate: '',
        hasTaskBrief: true,
      ),
    ];
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<_AssignmentRecord> get _filtered {
    final q = _search.trim().toLowerCase();
    return _rows
        .where((r) {
          final matchesQ =
              q.isEmpty ||
              r.title.toLowerCase().contains(q) ||
              r.course.toLowerCase().contains(q);
          final matchesC = _courseFilter.isEmpty || r.course == _courseFilter;
          final matchesS = _statusFilter.isEmpty || r.status == _statusFilter;
          return matchesQ && matchesC && matchesS;
        })
        .toList(growable: false);
  }

  Color _statusColor(AppPalette p, String status) {
    switch (status) {
      case 'Checked':
        return StatusColors.success;
      case 'Submitted':
        return p.primary;
      case 'Overdue':
        return StatusColors.danger;
      default:
        return StatusColors.warning;
    }
  }

  void _openDetail(_AssignmentRecord row) {
    final p = context.p;
    final fileCtrl = TextEditingController(
      text: row.submittedFile ?? 'assignment-work.pdf',
    );
    final noteCtrl = TextEditingController(text: row.note ?? '');
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final sp = ctx.p;
        final statusColor = _statusColor(sp, row.status);
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            16,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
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
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          row.course.toUpperCase(),
                          style: sp.style(
                            10.5,
                            w: FontWeight.w700,
                            color: sp.primary,
                            spacing: 1.0,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withAlpha(28),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          row.status,
                          style: sp.style(
                            11,
                            w: FontWeight.w700,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(row.title, style: sp.style(21, w: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(row.description, style: sp.style(13.5, color: sp.muted)),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: sp.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: sp.border),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Due date',
                                style: sp.style(11, color: sp.muted),
                              ),
                              Text(
                                row.dueDate.isEmpty
                                    ? 'No due date'
                                    : row.dueDate,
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
                                'Maximum marks',
                                style: sp.style(11, color: sp.muted),
                              ),
                              Text(
                                '100',
                                style: sp.style(13.5, w: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (row.isSubmitted) ...[
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: sp.card(radius: 14, shadow: false),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your submission',
                            style: sp.style(13, w: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${row.submittedFile} · ${row.submittedAt ?? ''}',
                            style: sp.style(
                              12.5,
                              color: sp.primary,
                              w: FontWeight.w600,
                            ),
                          ),
                          if ((row.note ?? '').isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              row.note!,
                              style: sp.style(12, color: sp.muted),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  BrandTextField(
                    controller: fileCtrl,
                    label: 'Submission file name',
                    hint: 'e.g. portfolio-task.pdf',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  BrandTextField(
                    controller: noteCtrl,
                    label: 'Note for your trainer (optional)',
                    hint: 'Share any details about your work…',
                  ),
                  const SizedBox(height: 16),
                  BrandPrimaryButton(
                    label: row.isSubmitted
                        ? 'Replace submission'
                        : 'Submit assignment',
                    trailingIcon: Icons.upload_rounded,
                    onPressed: () {
                      if (!formKey.currentState!.validate()) return;
                      setState(() {
                        _rows = _rows
                            .map(
                              (item) => item.id == row.id
                                  ? item.copyWith(
                                      submittedFile: fileCtrl.text.trim(),
                                      submittedAt: 'Just now',
                                      note: noteCtrl.text.trim(),
                                    )
                                  : item,
                            )
                            .toList(growable: false);
                      });
                      Navigator.of(ctx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: p.primary,
                          content: Text(
                            'Submission saved for ${row.title}.',
                            style: p.style(13, color: p.onPrimary),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final filtered = _filtered;

    final pendingCount = _rows.where((r) => r.status == 'Pending').length;
    final submittedCount = _rows
        .where((r) => r.status == 'Submitted' || r.status == 'Checked')
        .length;
    final overdueCount = _rows.where((r) => r.status == 'Overdue').length;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(title: 'Assignments', showBack: true),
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
              'Assignments',
              style: p.style(26, w: FontWeight.w700, spacing: -0.6),
            ),
            const SizedBox(height: 4),
            Text(
              'Your tasks, submissions and trainer feedback in one place.',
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
                _MetricCard(
                  label: 'Total assignments',
                  value: _rows.length.toString().padLeft(2, '0'),
                  note: 'Across 2 courses',
                ),
                _MetricCard(
                  label: 'Pending work',
                  value: pendingCount.toString().padLeft(2, '0'),
                  note: 'Ready to submit',
                  accent: StatusColors.warning,
                ),
                _MetricCard(
                  label: 'Submitted',
                  value: submittedCount.toString().padLeft(2, '0'),
                  note: 'Includes reviewed',
                  accent: p.primary,
                ),
                _MetricCard(
                  label: 'Overdue',
                  value: overdueCount.toString().padLeft(2, '0'),
                  note: 'Past due date',
                  accent: StatusColors.danger,
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Filter card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: p.card(radius: 18, shadow: false),
              child: Column(
                children: [
                  TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _search = v),
                    style: p.style(14),
                    decoration: InputDecoration(
                      hintText: 'Search assignment or course',
                      prefixIcon: Icon(Icons.search_rounded, color: p.muted),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          key: ValueKey('c_$_courseFilter'),
                          isExpanded: true,
                          initialValue: _courseFilter.isEmpty
                              ? null
                              : _courseFilter,
                          dropdownColor: p.surface,
                          hint: Text(
                            'All courses',
                            style: p.style(13, color: p.muted),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: '',
                              child: Text('All courses'),
                            ),
                            DropdownMenuItem(
                              value: 'IELTS',
                              child: Text('IELTS'),
                            ),
                            DropdownMenuItem(
                              value: 'Web Development',
                              child: Text('Web Development'),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _courseFilter = v ?? ''),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          key: ValueKey('s_$_statusFilter'),
                          isExpanded: true,
                          initialValue: _statusFilter.isEmpty
                              ? null
                              : _statusFilter,
                          dropdownColor: p.surface,
                          hint: Text(
                            'All status',
                            style: p.style(13, color: p.muted),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: '',
                              child: Text('All status'),
                            ),
                            DropdownMenuItem(
                              value: 'Pending',
                              child: Text('Pending'),
                            ),
                            DropdownMenuItem(
                              value: 'Overdue',
                              child: Text('Overdue'),
                            ),
                            DropdownMenuItem(
                              value: 'Submitted',
                              child: Text('Submitted'),
                            ),
                            DropdownMenuItem(
                              value: 'Checked',
                              child: Text('Checked'),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _statusFilter = v ?? ''),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            if (filtered.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: p.card(radius: 18, shadow: false),
                child: Column(
                  children: [
                    Text(
                      'No matching assignments',
                      style: p.style(16, w: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    BrandSecondaryButton(
                      label: 'Reset filters',
                      onPressed: () {
                        _searchCtrl.clear();
                        setState(() {
                          _search = '';
                          _courseFilter = '';
                          _statusFilter = '';
                        });
                      },
                    ),
                  ],
                ),
              )
            else
              ...filtered.map((row) {
                final color = _statusColor(p, row.status);
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: p.card(radius: 18, shadow: true),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              row.course.toUpperCase(),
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
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: color.withAlpha(28),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              row.status,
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
                      Text(row.title, style: p.style(16.5, w: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(row.description, style: p.style(13, color: p.muted)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.event_outlined, size: 15, color: p.muted),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              row.dueDate.isEmpty
                                  ? 'No due date'
                                  : 'Due ${row.dueDate}',
                              style: p.style(12, color: p.muted),
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () => _openDetail(row),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 38),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                            ),
                            child: Text(
                              row.status == 'Pending'
                                  ? 'Submit work ↗'
                                  : row.isSubmitted
                                  ? 'View submission ↗'
                                  : 'View task ↗',
                            ),
                          ),
                        ],
                      ),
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

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.note,
    this.accent,
  });

  final String label;
  final String value;
  final String note;
  final Color? accent;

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
          const SizedBox(height: 2),
          Text(
            value,
            style: p.style(20, w: FontWeight.w800, color: accent ?? p.text),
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
