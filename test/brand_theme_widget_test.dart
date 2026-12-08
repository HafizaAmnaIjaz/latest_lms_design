import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/main.dart';
import 'package:lms_design/model/brand_color_model.dart';
import 'package:lms_design/providers/brand_theme_provider.dart';
import 'package:lms_design/screens/welcome_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('AppPalette and BrandThemeProvider drive WelcomeScreen colors', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final provider = BrandThemeProvider();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: Consumer<BrandThemeProvider>(
          builder: (_, theme, __) => MaterialApp(
            theme: theme.lightTheme,
            darkTheme: theme.darkTheme,
            themeMode: theme.themeMode,
            home: WelcomeScreen(
              onExploreTap: () {},
              onCreateAccountTap: () {},
              onLoginTap: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Explore courses'), findsWidgets);

    final ctx = tester.element(find.byType(WelcomeScreen));
    expect(ctx.p.primary, BrandColors.defaults.primary);
    expect(ctx.p.isDark, isFalse);

    await provider.toggleTheme();
    await tester.pumpAndSettle();

    final darkCtx = tester.element(find.byType(WelcomeScreen));
    expect(darkCtx.p.isDark, isTrue);
    expect(darkCtx.p.primary, BrandColors.defaults.accent);
  });

  testWidgets('Core flow screens render and navigate using AppPalette', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => BrandThemeProvider(),
        child: const HexalabsStudentApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Welcome -> Explore courses
    final exploreBtn = find.widgetWithText(ElevatedButton, 'Explore courses');
    await tester.ensureVisible(exploreBtn);
    await tester.tap(exploreBtn);
    await tester.pumpAndSettle();
    expect(find.text('Available courses'), findsOneWidget);

    // Explore -> Course details (IELTS)
    final ieltsCard = find.text('IELTS');
    await tester.ensureVisible(ieltsCard);
    await tester.tap(ieltsCard);
    await tester.pumpAndSettle();
    expect(find.text('What you’ll learn'), findsOneWidget);

    // Course details -> Log in
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in'), findsWidgets);

    // Fill User ID & Password -> Student Dashboard
    await tester.enterText(find.byType(TextFormField).at(0), 'HX-0174');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret');
    final signInBtn = find.widgetWithText(ElevatedButton, 'Sign in');
    await tester.ensureVisible(signInBtn);
    await tester.tap(signInBtn);
    await tester.pumpAndSettle();
    expect(find.text('Welcome back, Khalid ✦'), findsOneWidget);

    // Student Dashboard -> My courses
    await tester.tap(find.text('Courses'));
    await tester.pumpAndSettle();
    expect(find.text('My courses'), findsWidgets);
  });
}
