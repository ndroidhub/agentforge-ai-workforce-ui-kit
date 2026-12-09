import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../painters/agentforge_painters.dart';
import '../theme/agentforge_theme.dart';

class ForgeCard extends StatelessWidget {
  const ForgeCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.elevated = false,
    this.borderColor,
    this.borderRadius = 16,
    this.glowColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool elevated;
  final Color? borderColor;
  final double borderRadius;
  final Color? glowColor;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final shadowColor = c.isDark
        ? (glowColor ?? c.primary).withValues(alpha: glowColor != null ? 0.14 : 0.06)
        : const Color(0xFF0B0D17).withValues(alpha: 0.06);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: c.isDark ? 18 : 16,
            offset: const Offset(0, 6),
          ),
          if (!c.isDark)
            BoxShadow(
              color: const Color(0xFF0B0D17).withValues(alpha: 0.03),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
        ],
      ),
      child: Material(
        color: elevated ? c.elevated : c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          side: BorderSide(color: borderColor ?? c.border, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

class ForgeBadge extends StatelessWidget {
  const ForgeBadge({
    super.key,
    required this.label,
    required this.color,
    this.small = false,
  });

  final String label;
  final Color color;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 7 : 9,
        vertical: small ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35), width: 1),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: color,
          fontSize: small ? 10 : 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

class ForgeButton extends StatelessWidget {
  const ForgeButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.variant = ForgeButtonVariant.primary,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final ForgeButtonVariant variant;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    Color bg;
    Color fg;
    Color border;
    switch (variant) {
      case ForgeButtonVariant.primary:
        bg = c.primary;
        fg = Colors.white;
        border = c.primary;
      case ForgeButtonVariant.danger:
        bg = c.accent;
        fg = Colors.white;
        border = c.accent;
      case ForgeButtonVariant.secondary:
        bg = c.elevated;
        fg = c.ink;
        border = c.border;
      case ForgeButtonVariant.ghost:
        bg = Colors.transparent;
        fg = c.muted;
        border = c.border;
    }

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 10 : 14,
            vertical: compact ? 7 : 10,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: border, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: compact ? 14 : 16, color: fg),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: fg,
                    fontSize: compact ? 12 : 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum ForgeButtonVariant { primary, secondary, danger, ghost }

class ForgeKpiTile extends StatelessWidget {
  const ForgeKpiTile({
    super.key,
    required this.label,
    required this.value,
    required this.delta,
    required this.deltaColor,
    this.sparkline,
  });

  final String label;
  final String value;
  final String delta;
  final Color deltaColor;
  final List<double>? sparkline;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: c.muted, fontSize: 11, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    color: c.ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Flexible(
                flex: 0,
                child: ForgeBadge(label: delta, color: deltaColor, small: true),
              ),
            ],
          ),
          if (sparkline != null) ...[
            const SizedBox(height: 8),
            SizedBox(
              height: 24,
              width: double.infinity,
              child: CustomPaint(
                painter: SparklinePainter(values: sparkline!, color: deltaColor),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Safe 390x844 Mobile Scaffold with zero RenderFlex overflow.
class ForgeMobileShell extends StatelessWidget {
  const ForgeMobileShell({
    super.key,
    required this.screenCode,
    required this.title,
    required this.subtitle,
    required this.body,
    this.trailing,
    this.bottomBar,
    this.showHeader = true,
  });

  final String screenCode;
  final String title;
  final String subtitle;
  final Widget body;
  final Widget? trailing;
  final Widget? bottomBar;
  final bool showHeader;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return Scaffold(
      backgroundColor: c.canvas,
      body: SafeArea(
        child: Column(
          children: [
            if (showHeader)
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                decoration: BoxDecoration(
                  color: c.surface,
                  border: Border(bottom: BorderSide(color: c.border, width: 1)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                      decoration: BoxDecoration(
                        color: c.primary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: c.primary.withValues(alpha: 0.35)),
                      ),
                      child: Text(
                        screenCode,
                        style: GoogleFonts.jetBrainsMono(
                          color: c.primary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.plusJakartaSans(
                              color: c.ink,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: c.muted, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    if (trailing != null) ...[
                      const SizedBox(width: 8),
                      trailing!,
                    ],
                    const SizedBox(width: 6),
                    const ForgeThemeTogglePill(compact: true),
                  ],
                ),
              ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(14),
                child: body,
              ),
            ),
            if (bottomBar != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: c.surface,
                  border: Border(top: BorderSide(color: c.border, width: 1)),
                ),
                child: bottomBar!,
              ),
          ],
        ),
      ),
    );
  }
}

/// Safe 1440x900 Widescreen Desktop Scaffold with persistent Sidebar & Top Bar.
class ForgeDesktopShell extends StatelessWidget {
  const ForgeDesktopShell({
    super.key,
    required this.screenCode,
    required this.title,
    required this.category,
    required this.body,
    this.headerActions,
    this.activeNavIndex = 0,
  });

  final String screenCode;
  final String title;
  final String category;
  final Widget body;
  final List<Widget>? headerActions;
  final int activeNavIndex;

  static const List<(IconData, String)> _navItems = [
    (Icons.grid_view_rounded, 'Command Center'),
    (Icons.hub_outlined, 'LLM Router'),
    (Icons.groups_2_outlined, 'Workforce Pods'),
    (Icons.code_rounded, 'Prompt Studio'),
    (Icons.schedule_rounded, 'Cron & Queues'),
    (Icons.shield_outlined, 'Compliance & RBAC'),
    (Icons.analytics_outlined, 'Cost & Telemetry'),
    (Icons.settings_outlined, 'Org & Security'),
  ];

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return Scaffold(
      backgroundColor: c.canvas,
      body: Row(
        children: [
          // Persistent Left Sidebar (232px)
          Container(
            width: 232,
            decoration: BoxDecoration(
              color: c.surface,
              border: Border(right: BorderSide(color: c.border, width: 1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
                  child: Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: c.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AgentForge OS',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.plusJakartaSans(
                                color: c.ink,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'US-EAST-1 PROD',
                              style: GoogleFonts.jetBrainsMono(
                                color: c.success,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: c.border),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemCount: _navItems.length,
                    itemBuilder: (context, idx) {
                      final item = _navItems[idx];
                      final selected = idx == activeNavIndex;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                        decoration: BoxDecoration(
                          color: selected
                              ? c.primary.withValues(alpha: 0.14)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: selected
                                ? c.primary.withValues(alpha: 0.35)
                                : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              item.$1,
                              size: 16,
                              color: selected ? c.primary : c.muted,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                item.$2,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: selected ? c.ink : c.muted,
                                  fontSize: 12.5,
                                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: ForgeCard(
                    elevated: true,
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Token Pool',
                              style: TextStyle(color: c.muted, fontSize: 11),
                            ),
                            Text(
                              '74.2%',
                              style: GoogleFonts.jetBrainsMono(
                                color: c.primary,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: 0.742,
                            minHeight: 6,
                            backgroundColor: c.border,
                            valueColor: AlwaysStoppedAnimation(c.primary),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '37.1M / 50M Monthly',
                          style: TextStyle(color: c.muted, fontSize: 10.5),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Main Workspace Area
          Expanded(
            child: Column(
              children: [
                // Top Breadcrumb & Action Bar
                Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  decoration: BoxDecoration(
                    color: c.surface,
                    border: Border(bottom: BorderSide(color: c.border, width: 1)),
                  ),
                  child: Row(
                    children: [
                      ForgeBadge(label: screenCode, color: c.primary),
                      const SizedBox(width: 10),
                      Text(
                        '$category  /',
                        style: TextStyle(color: c.muted, fontSize: 12.5),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            color: c.ink,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: c.elevated,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: c.border),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.search, size: 14, color: c.muted),
                            const SizedBox(width: 6),
                            Text(
                              'Semantic Search  ⌘K',
                              style: TextStyle(color: c.muted, fontSize: 11.5),
                            ),
                          ],
                        ),
                      ),
                      if (headerActions != null) ...[
                        const SizedBox(width: 10),
                        ...headerActions!,
                      ],
                      const SizedBox(width: 10),
                      const ForgeThemeTogglePill(),
                    ],
                  ),
                ),
                // Main Scrollable Canvas
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(22),
                    child: body,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Labeled progress bar row for quotas, pool capacity, and batch completion.
class ForgeProgressRow extends StatelessWidget {
  const ForgeProgressRow({
    super.key,
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final pct = (value.clamp(0.0, 1.0) * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: c.ink, fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$pct%',
              style: GoogleFonts.jetBrainsMono(color: color, fontSize: 11.5, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: value.clamp(0.0, 1.0),
            minHeight: 7,
            backgroundColor: c.elevated,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}


/// Live Dark / Light Mode Switcher Pill embedded in Mobile & Desktop shells.
class ForgeThemeTogglePill extends StatelessWidget {
  const ForgeThemeTogglePill({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final ctrl = AgentForgeThemeScope.maybeOf(context);
    return Tooltip(
      message: c.isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
      child: InkWell(
        onTap: () => ctrl?.toggle(),
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 8 : 10,
            vertical: compact ? 5 : 6,
          ),
          decoration: BoxDecoration(
            color: c.elevated,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: c.border, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                c.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                size: compact ? 14 : 15,
                color: c.isDark ? c.warning : c.primary,
              ),
              if (!compact) ...[
                const SizedBox(width: 6),
                Text(
                  c.isDark ? 'Light' : 'Dark',
                  style: TextStyle(
                    color: c.ink,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Interactive Segmented Tab Bar with badge counts.
class ForgeInteractiveTabs extends StatelessWidget {
  const ForgeInteractiveTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: c.elevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: c.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(tabs.length, (i) {
            final active = i == selectedIndex;
            return GestureDetector(
              onTap: () => onChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: active ? c.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: active ? c.primary.withValues(alpha: 0.45) : Colors.transparent,
                  ),
                ),
                child: Text(
                  tabs[i],
                  style: TextStyle(
                    color: active ? c.ink : c.muted,
                    fontSize: 11.5,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// Interactive Horizontal Filter Chips Strip.
class ForgeFilterStrip extends StatelessWidget {
  const ForgeFilterStrip({
    super.key,
    required this.filters,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> filters;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return SizedBox(
      height: 32,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final active = i == selectedIndex;
          return GestureDetector(
            onTap: () => onChanged(i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: active ? c.primary.withValues(alpha: 0.16) : c.surface,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: active ? c.primary : c.border,
                  width: 1,
                ),
              ),
              child: Text(
                filters[i],
                style: TextStyle(
                  color: active ? c.primary : c.muted,
                  fontSize: 11.5,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// AAA KPI Card with inline sparkline trend and semantic delta pill.
class ForgeSparkKpiCard extends StatelessWidget {
  const ForgeSparkKpiCard({
    super.key,
    required this.label,
    required this.value,
    required this.delta,
    required this.color,
    this.subtitle,
    this.points = const [0.32, 0.45, 0.41, 0.58, 0.64, 0.72, 0.88],
  });

  final String label;
  final String value;
  final String delta;
  final Color color;
  final String? subtitle;
  final List<double> points;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeCard(
      padding: const EdgeInsets.all(14),
      glowColor: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: c.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ForgeBadge(label: delta, color: color, small: true),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    color: c.ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(
                width: 64,
                height: 24,
                child: CustomPaint(
                  painter: _MiniSparkPainter(points: points, color: color),
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: c.muted, fontSize: 10.5),
            ),
          ],
        ],
      ),
    );
  }
}

class _MiniSparkPainter extends CustomPainter {
  const _MiniSparkPainter({required this.points, required this.color});
  final List<double> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final path = Path();
    for (int i = 0; i < points.length; i++) {
      final x = (i / (points.length - 1)) * size.width;
      final y = size.height - (points[i].clamp(0.05, 0.95) * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant _MiniSparkPainter old) =>
      old.color != color || old.points != points;
}

/// Interactive Tabular Enterprise Data Grid with selectable rows.
class ForgeDataTable extends StatelessWidget {
  const ForgeDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.selectedRow = -1,
    this.onRowTap,
  });

  final List<String> columns;
  final List<List<String>> rows;
  final int selectedRow;
  final ValueChanged<int>? onRowTap;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: c.elevated,
              border: Border(bottom: BorderSide(color: c.border)),
            ),
            child: Row(
              children: List.generate(columns.length, (i) {
                return Expanded(
                  flex: i == 0 ? 2 : 1,
                  child: Text(
                    columns[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.jetBrainsMono(
                      color: c.muted,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
              }),
            ),
          ),
          ...List.generate(rows.length, (r) {
            final row = rows[r];
            final active = r == selectedRow;
            return InkWell(
              onTap: onRowTap != null ? () => onRowTap!(r) : null,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: active ? c.primary.withValues(alpha: 0.10) : Colors.transparent,
                  border: r < rows.length - 1
                      ? Border(bottom: BorderSide(color: c.border.withValues(alpha: 0.6)))
                      : null,
                ),
                child: Row(
                  children: List.generate(columns.length, (col) {
                    final val = col < row.length ? row[col] : '—';
                    final isLast = col == columns.length - 1;
                    return Expanded(
                      flex: col == 0 ? 2 : 1,
                      child: isLast
                          ? Align(
                              alignment: Alignment.centerLeft,
                              child: ForgeBadge(
                                label: val,
                                color: val.contains('Alert') || val.contains('Block')
                                    ? c.accent
                                    : (val.contains('OK') || val.contains('Active') || val.contains('Pass')
                                        ? c.success
                                        : c.primary),
                                small: true,
                              ),
                            )
                          : Text(
                              val,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: col == 0
                                  ? TextStyle(
                                      color: c.ink,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    )
                                  : GoogleFonts.jetBrainsMono(
                                      color: c.muted,
                                      fontSize: 11.5,
                                    ),
                            ),
                    );
                  }),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

/// Rich Timeline Activity Feed for Mobile & Desktop Inspector panels.
class ForgeActivityFeed extends StatelessWidget {
  const ForgeActivityFeed({
    super.key,
    required this.items,
  });

  /// Each item: (title, subtitle, metricPill, color)
  final List<(String, String, String, Color)> items;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: List.generate(items.length, (i) {
          final item = items[i];
          return Padding(
            padding: EdgeInsets.only(bottom: i < items.length - 1 ? 10 : 0),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: item.$4,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.$1,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: c.ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        item.$2,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: c.muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ForgeBadge(label: item.$3, color: item.$4, small: true),
              ],
            ),
          );
        }),
      ),
    );
  }
}

/// Interactive Switch/Toggle Row for Guardrails, Controls, & Settings.
class ForgeControlRow extends StatelessWidget {
  const ForgeControlRow({
    super.key,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: c.ink,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: c.muted, fontSize: 11),
              ),
            ],
          ),
        ),
        Switch.adaptive(
          value: value,
          activeThumbColor: c.primary,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

/// Desktop 3-Zone AAA Split Workspace (Main Canvas + Right Live Inspector).
class ForgeSplitWorkspace extends StatelessWidget {
  const ForgeSplitWorkspace({
    super.key,
    required this.main,
    required this.inspector,
    this.topBanner,
  });

  final Widget main;
  final Widget inspector;
  final Widget? topBanner;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (topBanner != null) ...[
          topBanner!,
          const SizedBox(height: 16),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 7, child: main),
            const SizedBox(width: 16),
            Expanded(flex: 3, child: inspector),
          ],
        ),
      ],
    );
  }
}
