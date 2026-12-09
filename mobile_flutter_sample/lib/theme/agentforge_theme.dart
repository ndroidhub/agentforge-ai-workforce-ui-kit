import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Exact Light & Dark mode color tokens for AgentForge OS.
class AgentForgeColors {
  const AgentForgeColors({
    required this.canvas,
    required this.surface,
    required this.elevated,
    required this.primary,
    required this.accent,
    required this.success,
    required this.warning,
    required this.ink,
    required this.muted,
    required this.border,
    required this.isDark,
  });

  final Color canvas;
  final Color surface;
  final Color elevated;
  final Color primary;
  final Color accent;
  final Color success;
  final Color warning;
  final Color ink;
  final Color muted;
  final Color border;
  final bool isDark;

  static const AgentForgeColors dark = AgentForgeColors(
    canvas: Color(0xFF05050A),
    surface: Color(0xFF0E101D),
    elevated: Color(0xFF16192E),
    primary: Color(0xFF4F7DF3),
    accent: Color(0xFFE13B5A),
    success: Color(0xFF10B981),
    warning: Color(0xFFF59E0B),
    ink: Color(0xFFF4F5F8),
    muted: Color(0xFF9CA3AF),
    border: Color(0xFF232742),
    isDark: true,
  );

  static const AgentForgeColors light = AgentForgeColors(
    canvas: Color(0xFFF7F8FC),
    surface: Color(0xFFFFFFFF),
    elevated: Color(0xFFEEF1F8),
    primary: Color(0xFF255FBA),
    accent: Color(0xFFC1311D),
    success: Color(0xFF059669),
    warning: Color(0xFFD97706),
    ink: Color(0xFF0B0D17),
    muted: Color(0xFF52586B),
    border: Color(0xFFDCE1EE),
    isDark: false,
  );

  static AgentForgeColors of(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.dark ? dark : light;
  }
}

class AgentForgeThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void toggle() {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setDark(bool dark) {
    final next = dark ? ThemeMode.dark : ThemeMode.light;
    if (_themeMode != next) {
      _themeMode = next;
      notifyListeners();
    }
  }
}

class AgentForgeThemeScope extends InheritedNotifier<AgentForgeThemeController> {
  const AgentForgeThemeScope({
    super.key,
    required AgentForgeThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static AgentForgeThemeController of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AgentForgeThemeScope>();
    assert(scope != null, 'AgentForgeThemeScope not found in widget tree.');
    return scope!.notifier!;
  }

  static AgentForgeThemeController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AgentForgeThemeScope>()
        ?.notifier;
  }
}

class AgentForgeTheme {
  static ThemeData _buildTheme(AgentForgeColors c) {
    final baseText = GoogleFonts.interTextTheme(
      c.isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
    ).apply(
      bodyColor: c.ink,
      displayColor: c.ink,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: c.isDark ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: c.canvas,
      colorScheme: ColorScheme(
        brightness: c.isDark ? Brightness.dark : Brightness.light,
        primary: c.primary,
        onPrimary: Colors.white,
        secondary: c.accent,
        onSecondary: Colors.white,
        error: c.accent,
        onError: Colors.white,
        surface: c.surface,
        onSurface: c.ink,
      ),
      textTheme: baseText.copyWith(
        headlineLarge: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w800,
          color: c.ink,
          letterSpacing: -0.5,
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          color: c.ink,
          letterSpacing: -0.3,
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w700,
          color: c.ink,
        ),
        titleMedium: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w600,
          color: c.ink,
        ),
      ),
      dividerColor: c.border,
      cardColor: c.surface,
    );
  }

  static final ThemeData darkTheme = _buildTheme(AgentForgeColors.dark);
  static final ThemeData lightTheme = _buildTheme(AgentForgeColors.light);
}
