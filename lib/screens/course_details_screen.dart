import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_text_field.dart';

/// Flutter widget version of `app/screens/app-course.html`.
class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({
    super.key,
    required this.course,
    required this.onLoginTap,
    required this.onSignupTap,
  });

  final CourseModel course;
  final VoidCallback onLoginTap;
  final ValueChanged<CourseModel> onSignupTap;

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  final Set<int> _expandedModules = {0};

  int get _outlineLessonCount =>
      widget.course.modules.fold<int>(0, (sum, m) => sum + m.lessons.length);

  void _openRequestSheet(BuildContext context, {required bool isDemo}) {
    final p = context.p;
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final noteCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        final sp = sheetCtx.p;
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            18,
            20,
            MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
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
                  const SizedBox(height: 16),
                  Text(
                    isDemo ? 'DEMO REQUEST' : 'COURSE REGISTRATION',
                    style: sp.style(
                      11,
                      w: FontWeight.w700,
                      color: sp.primary,
                      spacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.course.name,
                    style: sp.style(22, w: FontWeight.w700),
                  ),
                  const SizedBox(height: 16),
                  BrandTextField(
                    controller: nameCtrl,
                    label: 'Full name',
                    hint: 'Enter your name',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  BrandTextField(
                    controller: phoneCtrl,
                    label: 'Contact number',
                    hint: '0300 0000000',
                    keyboardType: TextInputType.phone,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  BrandTextField(
                    controller: noteCtrl,
                    label: 'Preferred timing / note (optional)',
                    hint: 'Evening batch, online preferred…',
                  ),
                  const SizedBox(height: 18),
                  BrandPrimaryButton(
                    label: isDemo
                        ? 'Submit demo request'
                        : 'Submit registration',
                    onPressed: () {
                      if (!formKey.currentState!.validate()) return;
                      Navigator.of(sheetCtx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: p.primary,
                          content: Text(
                            isDemo
                                ? 'Demo request submitted for ${widget.course.name}.'
                                : 'Registration request received for ${widget.course.name}.',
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
    final course = widget.course;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: BrandPublicHeader(
        title: 'Course details',
        showBack: true,
        actionLabel: 'Log in',
        onActionTap: widget.onLoginTap,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: p.bg,
          border: Border(top: BorderSide(color: p.border)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
        child: SafeArea(
          top: false,
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Row(
                children: [
                  Expanded(
                    flex: 11,
                    child: BrandPrimaryButton(
                      label: 'Register for course',
                      onPressed: () =>
                          _openRequestSheet(context, isDemo: false),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 10,
                    child: BrandSecondaryButton(
                      label: 'Request demo',
                      onPressed: () => _openRequestSheet(context, isDemo: true),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: BrandAmbientBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
              children: [
                // Hero banner
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: p.gradient,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: p.border),
                    boxShadow: p.softShadow,
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Container(
                          width: 82,
                          height: 82,
                          decoration: BoxDecoration(
                            color: p.surface.withAlpha(35),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: p.onPrimary.withAlpha(64),
                            ),
                          ),
                          child: Icon(
                            course.coverIcon,
                            size: 40,
                            color: p.onPrimary,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 14,
                        bottom: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: p.surface,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            course.batch,
                            style: p.style(
                              11,
                              w: FontWeight.w600,
                              color: p.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  course.category.toUpperCase(),
                  style: p.style(
                    11,
                    w: FontWeight.w700,
                    color: p.primary,
                    spacing: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  course.name,
                  style: p.style(30, w: FontWeight.w700, spacing: -0.9),
                ),
                const SizedBox(height: 10),
                Text(
                  course.description,
                  style: p.style(14, color: p.muted, height: 1.6),
                ),
                const SizedBox(height: 20),

                // 3-column facts bar
                Container(
                  decoration: p.card(radius: 15, shadow: false),
                  child: IntrinsicHeight(
                    child: Row(
                      children: [
                        Expanded(
                          child: _FactCell(
                            label: 'Duration',
                            value: course.duration,
                          ),
                        ),
                        VerticalDivider(width: 1, color: p.border),
                        Expanded(
                          child: _FactCell(
                            label: 'Modules',
                            value: '${course.modules.length}',
                            sub: 'learning areas',
                          ),
                        ),
                        VerticalDivider(width: 1, color: p.border),
                        Expanded(
                          child: _FactCell(
                            label: 'Lessons',
                            value: '$_outlineLessonCount',
                            sub: 'in the outline',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 26),
                Text(
                  'What you’ll learn',
                  style: p.style(19, w: FontWeight.w700, spacing: -0.4),
                ),
                const SizedBox(height: 12),
                ...List.generate(course.modules.length, (index) {
                  final mod = course.modules[index];
                  final expanded = _expandedModules.contains(index);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: p.card(radius: 14, shadow: false),
                    child: Column(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            setState(() {
                              if (expanded) {
                                _expandedModules.remove(index);
                              } else {
                                _expandedModules.add(index);
                              }
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: p.primarySoft,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    '0${index + 1}',
                                    style: p.style(
                                      11.5,
                                      w: FontWeight.w700,
                                      color: p.primary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        mod.title,
                                        style: p.style(
                                          14.5,
                                          w: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        '${mod.lessons.length} lessons',
                                        style: p.style(11.5, color: p.muted),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  expanded
                                      ? Icons.keyboard_arrow_up_rounded
                                      : Icons.keyboard_arrow_down_rounded,
                                  color: p.muted,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (expanded)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(56, 0, 16, 14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: mod.lessons
                                  .map(
                                    (lesson) => Padding(
                                      padding: const EdgeInsets.only(top: 7),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 6,
                                            ),
                                            child: Container(
                                              width: 5,
                                              height: 5,
                                              decoration: BoxDecoration(
                                                color: p.accent,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              lesson,
                                              style: p.style(
                                                12.5,
                                                color: p.muted,
                                                height: 1.5,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 18),
                Text(
                  'Your course instructor',
                  style: p.style(19, w: FontWeight.w700, spacing: -0.4),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: p.card(radius: 15, shadow: false),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 23,
                        backgroundColor: p.primarySoft,
                        child: Text(
                          course.trainerInitials,
                          style: p.style(
                            14,
                            w: FontWeight.w700,
                            color: p.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course.trainer,
                              style: p.style(14.5, w: FontWeight.w600),
                            ),
                            Text(
                              course.category,
                              style: p.style(12, color: p.muted),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                Text(
                  'Joining this course',
                  style: p.style(19, w: FontWeight.w700, spacing: -0.4),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: p.primarySoft,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: p.border),
                  ),
                  child: Text(
                    'Register your interest or request a demo first. Admissions will confirm fees, available batches and the delivery mode before enrollment.',
                    style: p.style(12.5, color: p.muted, height: 1.65),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: p.border)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'New to the learning app?',
                              style: p.style(13.5, w: FontWeight.w600),
                            ),
                            Text(
                              'Create your student account.',
                              style: p.style(12, color: p.muted),
                            ),
                          ],
                        ),
                      ),
                      BrandTextLink(
                        label: 'Sign up',
                        trailingIcon: Icons.arrow_forward_rounded,
                        onTap: () => widget.onSignupTap(course),
                      ),
                    ],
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

class _FactCell extends StatelessWidget {
  const _FactCell({required this.label, required this.value, this.sub});

  final String label;
  final String value;
  final String? sub;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: p.style(10.5, color: p.muted)),
          const SizedBox(height: 4),
          Text(value, style: p.style(12.5, w: FontWeight.w700, height: 1.35)),
          if (sub != null) ...[
            const SizedBox(height: 1),
            Text(sub!, style: p.style(11, color: p.muted)),
          ],
        ],
      ),
    );
  }
}
