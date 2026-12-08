import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/model/course_model.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_text_field.dart';

/// Flutter widget version of `app/screens/login.html`.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.onLoginSuccess,
    required this.onSignupTap,
    required this.onWelcomeTap,
    this.selectedCourse,
  });

  final VoidCallback onLoginSuccess;
  final VoidCallback onSignupTap;
  final VoidCallback onWelcomeTap;
  final CourseModel? selectedCourse;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _obscurePassword = true;
  bool _rememberMe = false;
  bool _recoveryMode = false;
  bool _submitting = false;
  String? _statusMessage;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _statusMessage = null;
    });

    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;

    if (_recoveryMode) {
      setState(() {
        _submitting = false;
        _statusMessage =
            'Recovery instructions prepared for ${_userCtrl.text.trim()}. Your administrator can restore portal access.';
      });
      return;
    }

    setState(() => _submitting = false);
    widget.onLoginSuccess();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;

    return Scaffold(
      backgroundColor: p.bg,
      appBar: BrandPublicHeader(
        title: _recoveryMode ? 'Recover access' : 'Sign in',
        showBack: true,
        onBack: _recoveryMode
            ? () => setState(() {
                _recoveryMode = false;
                _statusMessage = null;
              })
            : null,
      ),
      body: BrandAmbientBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              child: Column(
                children: [
                  const BrandLogoMark(),
                  const SizedBox(height: 10),
                  Text(
                    _recoveryMode
                        ? 'Enter your User ID to recover access.'
                        : 'Your workspace. One simple sign-in.',
                    textAlign: TextAlign.center,
                    style: p.style(14.5, color: p.muted),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: p.card(radius: 22, shadow: true),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.selectedCourse != null) ...[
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
                                    widget.selectedCourse!.name,
                                    style: p.style(14.5, w: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          if (_statusMessage != null) ...[
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              margin: const EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: StatusColors.success.withAlpha(24),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: StatusColors.success.withAlpha(90),
                                ),
                              ),
                              child: Text(
                                _statusMessage!,
                                style: p.style(
                                  12.5,
                                  w: FontWeight.w500,
                                  color: p.text,
                                ),
                              ),
                            ),
                          ],
                          BrandTextField(
                            controller: _userCtrl,
                            label: 'User ID',
                            hint: 'e.g. HX-0174',
                            prefixIcon: Icons.badge_outlined,
                            textInputAction: _recoveryMode
                                ? TextInputAction.done
                                : TextInputAction.next,
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Enter your User ID.'
                                : null,
                          ),
                          if (!_recoveryMode) ...[
                            const SizedBox(height: 16),
                            BrandTextField(
                              controller: _passwordCtrl,
                              label: 'Password',
                              hint: 'Enter your password',
                              prefixIcon: Icons.lock_outline_rounded,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  size: 20,
                                  color: p.muted,
                                ),
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                              ),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Enter your password.'
                                  : null,
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                runSpacing: 4,
                                children: [
                                  InkWell(
                                    onTap: () => setState(
                                      () => _rememberMe = !_rememberMe,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Checkbox(
                                          value: _rememberMe,
                                          activeColor: p.primary,
                                          visualDensity: VisualDensity.compact,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          onChanged: (v) => setState(
                                            () => _rememberMe = v ?? false,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Remember me',
                                          style: p.style(13, color: p.muted),
                                        ),
                                      ],
                                    ),
                                  ),
                                  BrandTextLink(
                                    label: 'Forgot password?',
                                    fontSize: 13,
                                    onTap: () => setState(() {
                                      _recoveryMode = true;
                                      _statusMessage = null;
                                    }),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 18),
                          BrandPrimaryButton(
                            label: _recoveryMode ? 'Continue' : 'Sign in',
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
                                'New student?',
                                style: p.style(13, color: p.muted),
                              ),
                              BrandTextLink(
                                label: 'Sign up',
                                onTap: widget.onSignupTap,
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
