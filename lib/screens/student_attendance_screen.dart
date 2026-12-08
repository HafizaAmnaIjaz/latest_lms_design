import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';

class _AttendanceRecord {
  const _AttendanceRecord({
    required this.roll,
    required this.course,
    required this.date,
    required this.status,
    required this.mode,
  });

  final String roll;
  final String course;
  final String date;
  final String status; // Present, Absent
  final String mode; // Online, Physical
}

/// Flutter widget version of `app/screens/student-attendance.html`.
class StudentAttendanceScreen extends StatefulWidget {
  const StudentAttendanceScreen({super.key});

  @override
  State<StudentAttendanceScreen> createState() =>
      _StudentAttendanceScreenState();
}

class _StudentAttendanceScreenState extends State<StudentAttendanceScreen> {
  final _searchCtrl = TextEditingController();
  String _search = '';
  String _courseFilter = '';
  String _statusFilter = '';
  String _modeFilter = '';

  static const List<_AttendanceRecord> _records = [
    _AttendanceRecord(
      roll: '01279',
      course: 'Elementary Level 50 & 60 WPM',
      date: '03 Nov 2026',
      status: 'Present',
      mode: 'Online',
    ),
    _AttendanceRecord(
      roll: 'Demo-26-0042',
      course: 'IELTS',
      date: '10 Sep 2026',
      status: 'Absent',
      mode: 'Physical',
    ),
    _AttendanceRecord(
      roll: 'Demo-26-0042',
      course: 'IELTS',
      date: '13 May 2025',
      status: 'Present',
      mode: 'Online',
    ),
    _AttendanceRecord(
      roll: 'D0124',
      course: 'Web Development',
      date: '09 May 2025',
      status: 'Present',
      mode: 'Online',
    ),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<String> get _courses =>
      _records.map((r) => r.course).toSet().toList(growable: false);

  List<_AttendanceRecord> get _filtered {
    final q = _search.trim().toLowerCase();
    return _records
        .where((r) {
          final matchesQ =
              q.isEmpty ||
              r.roll.toLowerCase().contains(q) ||
              r.course.toLowerCase().contains(q);
          final matchesC = _courseFilter.isEmpty || r.course == _courseFilter;
          final matchesS = _statusFilter.isEmpty || r.status == _statusFilter;
          final matchesM = _modeFilter.isEmpty || r.mode == _modeFilter;
          return matchesQ && matchesC && matchesS && matchesM;
        })
        .toList(growable: false);
  }

  void _reset() {
    _searchCtrl.clear();
    setState(() {
      _search = '';
      _courseFilter = '';
      _statusFilter = '';
      _modeFilter = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final filtered = _filtered;
    final presentTotal = _records.where((r) => r.status == 'Present').length;
    final absentTotal = _records.length - presentTotal;
    final rate = (_records.isEmpty ? 0 : (presentTotal / _records.length * 100))
        .round();

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(title: 'Attendance', showBack: true),
      body: BrandAmbientBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          children: [
            Text(
              'ALL RECORDED SESSIONS',
              style: p.style(
                10.5,
                w: FontWeight.w700,
                color: p.primary,
                spacing: 1.1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Attendance',
              style: p.style(26, w: FontWeight.w700, spacing: -0.6),
            ),
            const SizedBox(height: 4),
            Text(
              'Your class participation, clearly in view.',
              style: p.style(13.5, color: p.muted),
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.85,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _AttMetric(
                  label: 'Overall attendance',
                  value: '$rate%',
                  note: '$presentTotal of ${_records.length} sessions',
                  color: p.primary,
                ),
                _AttMetric(
                  label: 'Total sessions',
                  value: _records.length.toString().padLeft(2, '0'),
                  note: 'Across ${_courses.length} courses',
                ),
                _AttMetric(
                  label: 'Present',
                  value: presentTotal.toString().padLeft(2, '0'),
                  note: 'Sessions attended',
                  color: StatusColors.success,
                ),
                _AttMetric(
                  label: 'Absent',
                  value: absentTotal.toString().padLeft(2, '0'),
                  note: 'Session missed',
                  color: StatusColors.danger,
                ),
              ],
            ),
            const SizedBox(height: 18),

            // By course summary
            Container(
              padding: const EdgeInsets.all(16),
              decoration: p.card(radius: 18, shadow: false),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('By course', style: p.style(16, w: FontWeight.w700)),
                  const SizedBox(height: 10),
                  ..._courses.map((course) {
                    final rows = _records
                        .where((r) => r.course == course)
                        .toList();
                    final pres = rows
                        .where((r) => r.status == 'Present')
                        .length;
                    final courseRate = (pres / rows.length * 100).round();
                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => setState(() => _courseFilter = course),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    course,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: p.style(13.5, w: FontWeight.w600),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '$courseRate%',
                                  style: p.style(
                                    13.5,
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
                                value: pres / rows.length,
                                minHeight: 6,
                                backgroundColor: p.chip,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  p.primary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '$pres of ${rows.length} sessions attended',
                              style: p.style(11, color: p.muted),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Filters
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
                      hintText: 'Roll number or course',
                      prefixIcon: Icon(Icons.search_rounded, color: p.muted),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          key: ValueKey('att_s_$_statusFilter'),
                          isExpanded: true,
                          initialValue: _statusFilter.isEmpty
                              ? null
                              : _statusFilter,
                          dropdownColor: p.surface,
                          hint: Text(
                            'All statuses',
                            style: p.style(13, color: p.muted),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: '',
                              child: Text('All statuses'),
                            ),
                            DropdownMenuItem(
                              value: 'Present',
                              child: Text('Present'),
                            ),
                            DropdownMenuItem(
                              value: 'Absent',
                              child: Text('Absent'),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _statusFilter = v ?? ''),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          key: ValueKey('att_m_$_modeFilter'),
                          isExpanded: true,
                          initialValue: _modeFilter.isEmpty
                              ? null
                              : _modeFilter,
                          dropdownColor: p.surface,
                          hint: Text(
                            'All modes',
                            style: p.style(13, color: p.muted),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: '',
                              child: Text('All modes'),
                            ),
                            DropdownMenuItem(
                              value: 'Online',
                              child: Text('Online'),
                            ),
                            DropdownMenuItem(
                              value: 'Physical',
                              child: Text('Physical'),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _modeFilter = v ?? ''),
                        ),
                      ),
                    ],
                  ),
                  if (_courseFilter.isNotEmpty ||
                      _statusFilter.isNotEmpty ||
                      _modeFilter.isNotEmpty ||
                      _search.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: BrandTextLink(
                        label: 'Reset filters',
                        onTap: _reset,
                      ),
                    ),
                  ],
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
                      'No matching attendance',
                      style: p.style(16, w: FontWeight.w700),
                    ),
                    const SizedBox(height: 10),
                    BrandSecondaryButton(
                      label: 'Clear filters',
                      onPressed: _reset,
                    ),
                  ],
                ),
              )
            else
              ...filtered.map((r) {
                final present = r.status == 'Present';
                final badgeColor = present
                    ? StatusColors.success
                    : StatusColors.danger;
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: p.card(radius: 16, shadow: false),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.course,
                              style: p.style(14.5, w: FontWeight.w700),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Roll ${r.roll} · ${r.date}',
                              style: p.style(12, color: p.muted),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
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
                              r.status,
                              style: p.style(
                                11,
                                w: FontWeight.w700,
                                color: badgeColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(r.mode, style: p.style(11.5, color: p.muted)),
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

class _AttMetric extends StatelessWidget {
  const _AttMetric({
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
            style: p.style(10, color: p.muted),
          ),
        ],
      ),
    );
  }
}
