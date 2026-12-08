import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/data/sample_courses_data.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_text_field.dart';

/// Flutter widget version of `app/screens/signup.html`.
class SignupScreen extends StatefulWidget {
  const SignupScreen({
    super.key,
    required this.onSignupComplete,
    required this.onLoginTap,
    required this.onWelcomeTap,
    this.initialCourse,
  });

  final ValueChanged<CourseModel?> onSignupComplete;
  final VoidCallback onLoginTap;
  final VoidCallback onWelcomeTap;
  final CourseModel? initialCourse;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  String? _selectedCourseId;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _selectedCourseId = widget.initialCourse?.id;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  CourseModel? get _selectedCourse {
    if (_selectedCourseId == null) return null;
    for (final c in SampleCoursesData.allCourses) {
      if (c.id == _selectedCourseId) return c;
    }
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    setState(() => _submitting = false);
    widget.onSignupComplete(_selectedCourse);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final course = _selectedCourse;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(title: 'Sign up', showBack: true),
      body: BrandAmbientBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              child: Column(
                children: [
                  const BrandLogoMark(),
                  const SizedBox(height: 8),
                  Text(
                    'Student sign-up',
                    style: p.style(15, w: FontWeight.w600, color: p.muted),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: p.card(radius: 22, shadow: true),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (course != null) ...[
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              margin: const EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: p.primarySoft,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: p.border),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'YOUR SELECTED COURSE',
                                    style: p.style(
                                      10,
                                      w: FontWeight.w700,
                                      color: p.primary,
                                      spacing: 0.8,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    course.name,
                                    style: p.style(14.5, w: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          BrandTextField(
                            controller: _nameCtrl,
                            label: 'Full name',
                            hint: 'Enter your full name',
                            prefixIcon: Icons.person_outline_rounded,
                            textInputAction: TextInputAction.next,
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Enter your full name.'
                                : null,
                          ),
                          const SizedBox(height: 14),
                          BrandTextField(
                            controller: _phoneCtrl,
                            label: 'Contact number',
                            hint: '0300 0000000',
                            prefixIcon: Icons.phone_outlined,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Enter your contact number.'
                                : null,
                          ),
                          const SizedBox(height: 14),
                          BrandTextField(
                            controller: _emailCtrl,
                            label: 'Email',
                            hint: 'student@example.com',
                            prefixIcon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Enter your email.';
                              }
                              if (!v.contains('@')) {
                                return 'Enter a valid email address.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Course',
                            style: p.style(12, w: FontWeight.w600),
                          ),
                          const SizedBox(height: 6),
                          DropdownButtonFormField<String>(
                            isExpanded: true,
                            initialValue: _selectedCourseId,
                            dropdownColor: p.surface,
                            style: p.style(14.5, w: FontWeight.w500),
                            hint: Text(
                              'Choose a course',
                              style: p.style(14, color: p.muted),
                            ),
                            decoration: const InputDecoration(
                              prefixIcon: Icon(
                                Icons.menu_book_outlined,
                                size: 20,
                              ),
                            ),
                            items: SampleCoursesData.allCourses
                                .map(
                                  (c) => DropdownMenuItem<String>(
                                    value: c.id,
                                    child: Text(c.name),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _selectedCourseId = value),
                            validator: (v) => (v == null || v.isEmpty)
                                ? 'Please choose a course.'
                                : null,
                          ),
                          const SizedBox(height: 20),
                          BrandPrimaryButton(
                            label: 'Sign up',
                            trailingIcon: Icons.arrow_forward_rounded,
                            isLoading: _submitting,
                            onPressed: _submit,
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 4,
                            children: [
                              Text(
                                'Already registered?',
                                style: p.style(13, color: p.muted),
                              ),
                              BrandTextLink(
                                label: 'Log in',
                                onTap: widget.onLoginTap,
                              ),
                              Text('·', style: p.style(13, color: p.muted)),
                              BrandTextLink(
                                label: 'Home',
                                onTap: widget.onWelcomeTap,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '© 2026 Hexalabs. All rights reserved.',
                    style: p.style(12, color: p.muted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
