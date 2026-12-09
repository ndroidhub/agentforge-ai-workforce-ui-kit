import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/agentforge_data.dart';
import '../painters/agentforge_painters.dart';
import '../theme/agentforge_theme.dart';
import 'agentforge_widgets.dart';

/// Selects a domain-appropriate CustomPainter for any screen ID 1..250.
CustomPainter forgePainterForId(int id, AgentForgeColors c) {
  final batch = ((id - 1) ~/ 50) + 1;
  final mod = id % 5;
  switch (batch) {
    case 1:
      switch (mod) {
        case 0:
          return RadialWorkforcePainter(
            primary: c.primary,
            accent: c.accent,
            success: c.success,
            border: c.border,
            surface: c.surface,
          );
        case 1:
          return TelemetryGaugePainter(
            progress: 0.78 + (id % 15) * 0.01,
            activeColor: c.primary,
            trackColor: c.border,
          );
        case 2:
          return RadarCapabilityPainter(
            scores: const [0.92, 0.85, 0.78, 0.94, 0.88, 0.81],
            primary: c.primary,
            border: c.border,
          );
        case 3:
          return DonutAllocationPainter(
            segments: const [0.38, 0.27, 0.21, 0.14],
            colors: [c.primary, c.success, c.warning, c.accent],
          );
        default:
          return TradeoffCurvePainter(
            effort: 0.72,
            primary: c.primary,
            success: c.success,
            border: c.border,
          );
      }
    case 2:
      switch (mod) {
        case 0:
          return DagTopologyPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            accent: c.accent,
            border: c.border,
            surface: c.surface,
          );
        case 1:
          return BranchFlowPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            surface: c.surface,
          );
        case 2:
          return McpTopologyPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
            surface: c.surface,
          );
        case 3:
          return ApiSchemaGraphPainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
            surface: c.surface,
          );
        default:
          return WebhookThroughputPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
          );
      }
    case 3:
      switch (mod) {
        case 0:
          return FlamegraphTracePainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            accent: c.accent,
          );
        case 1:
          return SwarmHeatmapPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 2:
          return RiskMatrixPainter(
            success: c.success,
            warning: c.warning,
            accent: c.accent,
            border: c.border,
          );
        case 3:
          return ApprovalFunnelPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            accent: c.accent,
          );
        default:
          return RpcLatencyPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
          );
      }
    case 4:
      switch (mod) {
        case 0:
          return VectorClusterPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            accent: c.accent,
          );
        case 1:
          return RetrievalScorePainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
          );
        case 2:
          return MemoryGraphPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
            surface: c.surface,
          );
        case 3:
          return ContextCompressionPainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
          );
        default:
          return SandboxResourcePainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
      }
    case 5:
      switch (mod) {
        case 0:
          return SecurityShieldPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            border: c.border,
          );
        case 1:
          return AuditLedgerPainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
          );
        case 2:
          return FinopsBurnPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 3:
          return LatencyHeatmapPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            border: c.border,
          );
        default:
          return CanaryRolloutPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
      }
    case 6:
      switch (mod) {
        case 0:
          return CodeDiffHeatmapPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            border: c.border,
          );
        case 1:
          return CiPipelineStagePainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
            surface: c.surface,
          );
        case 2:
          return SandboxResourcePainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 3:
          return DomTreePainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
            surface: c.surface,
          );
        default:
          return ApiSchemaGraphPainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
            surface: c.surface,
          );
      }
    case 7:
      switch (mod) {
        case 0:
          return SourceCredibilityPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 1:
          return CitationWebPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            border: c.border,
            surface: c.surface,
          );
        case 2:
          return VectorClusterPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            accent: c.accent,
          );
        case 3:
          return RetrievalScorePainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
          );
        default:
          return MemoryGraphPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
            surface: c.surface,
          );
      }
    case 8:
      switch (mod) {
        case 0:
          return DomTreePainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
            surface: c.surface,
          );
        case 1:
          return WebhookThroughputPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
          );
        case 2:
          return RpcLatencyPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
          );
        case 3:
          return McpTopologyPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
            surface: c.surface,
          );
        default:
          return DagTopologyPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            accent: c.accent,
            border: c.border,
            surface: c.surface,
          );
      }
    case 9:
      switch (mod) {
        case 0:
          return ConsensusVotePainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            border: c.border,
          );
        case 1:
          return SwarmHeatmapPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 2:
          return BranchFlowPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            surface: c.surface,
          );
        case 3:
          return EvalMatrixPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        default:
          return RadarCapabilityPainter(
            scores: const [0.90, 0.84, 0.79, 0.93, 0.86, 0.82],
            primary: c.primary,
            border: c.border,
          );
      }
    case 10:
      switch (mod) {
        case 0:
          return CanaryRolloutPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 1:
          return LatencyHeatmapPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            border: c.border,
          );
        case 2:
          return FinopsBurnPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 3:
          return AnomalyBandPainter(
            primary: c.primary,
            accent: c.accent,
            border: c.border,
          );
        default:
          return TelemetryGaugePainter(
            progress: 0.82 + (id % 12) * 0.01,
            activeColor: c.primary,
            trackColor: c.border,
          );
      }
    case 11:
    case 12:
    case 13:
      switch (mod) {
        case 0:
          return SqlLineagePainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
            surface: c.surface,
          );
        case 1:
          return AnomalyBandPainter(
            primary: c.primary,
            accent: c.accent,
            border: c.border,
          );
        case 2:
          return FinopsBurnPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 3:
          return EvalMatrixPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        default:
          return LatencyHeatmapPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            border: c.border,
          );
      }
    case 14:
      switch (mod) {
        case 0:
          return DealPipelinePainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 1:
          return IntentSignalPainter(
            primary: c.primary,
            success: c.success,
            accent: c.accent,
            border: c.border,
          );
        case 2:
          return ContentFunnelPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 3:
          return ApprovalFunnelPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            accent: c.accent,
          );
        default:
          return RadarCapabilityPainter(
            scores: const [0.89, 0.91, 0.83, 0.87, 0.92, 0.85],
            primary: c.primary,
            border: c.border,
          );
      }
    case 15:
      switch (mod) {
        case 0:
          return VoiceWaveformPainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
          );
        case 1:
          return TicketDeflectionPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 2:
          return HeartbeatEkgPainter(color: c.success);
        case 3:
          return RpcLatencyPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
          );
        default:
          return TelemetryGaugePainter(
            progress: 0.88 + (id % 9) * 0.01,
            activeColor: c.success,
            trackColor: c.border,
          );
      }
    default:
      switch (batch % 6) {
        case 0:
          return ContractRedlinePainter(
            primary: c.primary,
            accent: c.accent,
            success: c.success,
            border: c.border,
          );
        case 1:
          return IncidentTimelinePainter(
            primary: c.primary,
            accent: c.accent,
            success: c.success,
            border: c.border,
            surface: c.surface,
          );
        case 2:
          return TreasuryCashflowPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
        case 3:
          return CandidateRadarPainter(
            primary: c.primary,
            success: c.success,
            border: c.border,
          );
        case 4:
          return SupplyChainMeshPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
            surface: c.surface,
          );
        default:
          return SdkTrafficPainter(
            primary: c.primary,
            success: c.success,
            warning: c.warning,
            border: c.border,
          );
      }
  }
}

List<List<String>> _domainRowsFor(ScreenMeta meta, int filterIdx) {
  final prefix = meta.category.split(' ').first;
  final region = filterIdx == 1
      ? 'us-east-1'
      : (filterIdx == 2 ? 'us-west-2' : 'us-central-1');
  return [
    ['$prefix-Pod-01', region, '${14 + (meta.id % 19)} ms', 'Active'],
    ['$prefix-Pod-02', 'us-west-2', '${22 + (meta.id % 25)} ms', 'OK'],
    ['$prefix-Guard-03', region, '${9 + (meta.id % 11)} ms', 'Pass'],
    ['$prefix-Audit-04', 'us-east-1', '${38 + (meta.id % 30)} ms', meta.id % 4 == 0 ? 'Alert' : 'OK'],
  ];
}

/// High-Functionality AAA Interactive Mobile Screen (390x844).
class ForgeAaaMobileScreen extends StatefulWidget {
  const ForgeAaaMobileScreen({super.key, required this.meta});

  final ScreenMeta meta;

  @override
  State<ForgeAaaMobileScreen> createState() => _ForgeAaaMobileScreenState();
}

class _ForgeAaaMobileScreenState extends State<ForgeAaaMobileScreen> {
  int _tab = 0;
  int _filter = 0;
  int _selectedRow = 0;
  bool _guardrailOn = true;
  bool _autoScale = true;
  double _threshold = 0.84;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final meta = widget.meta;
    final rows = _domainRowsFor(meta, _filter);
    final selected = rows[_selectedRow.clamp(0, rows.length - 1)];
    final variant = meta.id % 6;

    return ForgeMobileShell(
      screenCode: meta.code,
      title: meta.title,
      subtitle: '${meta.category} • ${meta.archetype}',
      trailing: ForgeBadge(label: 'US-PROD', color: c.success, small: true),
      bottomBar: Row(
        children: [
          Expanded(
            child: ForgeButton(
              label: _guardrailOn ? 'Apply Policy' : 'Enable Guard',
              icon: Icons.bolt_rounded,
              compact: true,
              onTap: () => setState(() => _guardrailOn = true),
            ),
          ),
          const SizedBox(width: 8),
          ForgeButton(
            label: 'Inspect',
            variant: ForgeButtonVariant.secondary,
            compact: true,
            onTap: () => setState(() => _tab = (_tab + 1) % 3),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ForgeInteractiveTabs(
            tabs: const ['Live Studio', 'Telemetry', 'Governance'],
            selectedIndex: _tab,
            onChanged: (i) => setState(() => _tab = i),
          ),
          const SizedBox(height: 10),
          ForgeFilterStrip(
            filters: const ['All Regions', 'us-east-1', 'us-west-2', 'SOC 2 II'],
            selectedIndex: _filter,
            onChanged: (i) => setState(() => _filter = i),
          ),
          const SizedBox(height: 12),
          if (variant == 0 || variant == 2 || variant == 4) ...[
            Row(
              children: [
                Expanded(
                  child: ForgeSparkKpiCard(
                    label: 'Throughput',
                    value: '${1240 + (meta.id * 7) % 850}/m',
                    delta: '+${8 + (meta.id % 14)}%',
                    color: c.primary,
                    subtitle: '99.98% SLA',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ForgeSparkKpiCard(
                    label: 'Monthly ROI',
                    value: '\$${(42.5 + (meta.id % 35)).toStringAsFixed(1)}K',
                    delta: 'Verified',
                    color: c.success,
                    subtitle: 'FinOps USD',
                    points: const [0.22, 0.36, 0.48, 0.54, 0.69, 0.81, 0.92],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          if (_tab == 0 || _tab == 1) ...[
            ForgeCard(
              glowColor: c.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          meta.archetype,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            color: c.ink,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      ForgeBadge(
                        label: _guardrailOn ? 'LIVE' : 'PAUSED',
                        color: _guardrailOn ? c.success : c.warning,
                        small: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 146,
                    width: double.infinity,
                    child: CustomPaint(painter: forgePainterForId(meta.id, c)),
                  ),
                  const SizedBox(height: 10),
                  ForgeProgressRow(
                    label: '${meta.category} Policy Confidence',
                    value: _threshold,
                    color: c.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (variant == 1 || variant == 3 || _tab == 1) ...[
            ForgeDataTable(
              columns: const ['NODE', 'REGION', 'P95', 'STATE'],
              rows: rows,
              selectedRow: _selectedRow,
              onRowTap: (r) => setState(() => _selectedRow = r),
            ),
            const SizedBox(height: 10),
            ForgeCard(
              elevated: true,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(Icons.terminal_rounded, color: c.primary, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Selected: ${selected[0]} (${selected[1]}) • ${selected[2]}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.jetBrainsMono(
                        color: c.ink,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ForgeControlRow(
                  label: 'Zero-Trust Guardrail Lock',
                  subtitle: 'SOC 2 Type II & PII redaction',
                  value: _guardrailOn,
                  onChanged: (v) => setState(() => _guardrailOn = v),
                ),
                Divider(height: 14, color: c.border),
                ForgeControlRow(
                  label: 'Adaptive Pod Auto-Scale',
                  subtitle: 'US multi-region burst routing',
                  value: _autoScale,
                  onChanged: (v) => setState(() => _autoScale = v),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      'Confidence Floor',
                      style: TextStyle(color: c.muted, fontSize: 11),
                    ),
                    Expanded(
                      child: Slider(
                        value: _threshold,
                        min: 0.50,
                        max: 0.99,
                        activeColor: c.primary,
                        onChanged: (v) => setState(() => _threshold = v),
                      ),
                    ),
                    Text(
                      '${(_threshold * 100).round()}%',
                      style: GoogleFonts.jetBrainsMono(
                        color: c.primary,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ForgeActivityFeed(
            items: [
              ('${meta.title} Synced', 'us-east-1 • 12ms ago', 'PASS', c.success),
              ('Policy Check #${meta.id + 100}', 'SOC 2 Type II verified', 'VERIFIED', c.primary),
              ('Token Budget Guard', 'USD \$0.014 / run', 'FINOPS', c.warning),
            ],
          ),
        ],
      ),
    );
  }
}

/// High-Functionality AAA 3-Zone Interactive Desktop Screen (1440x900).
class ForgeAaaDesktopScreen extends StatefulWidget {
  const ForgeAaaDesktopScreen({super.key, required this.meta, this.navIndex = 0});

  final ScreenMeta meta;
  final int navIndex;

  @override
  State<ForgeAaaDesktopScreen> createState() => _ForgeAaaDesktopScreenState();
}

class _ForgeAaaDesktopScreenState extends State<ForgeAaaDesktopScreen> {
  int _tab = 0;
  int _filter = 0;
  int _selectedRow = 0;
  bool _guardrailOn = true;
  bool _autoFailover = true;
  double _threshold = 0.88;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final meta = widget.meta;
    final rows = _domainRowsFor(meta, _filter);
    final selected = rows[_selectedRow.clamp(0, rows.length - 1)];

    return ForgeDesktopShell(
      screenCode: meta.desktopCode,
      title: meta.title,
      category: meta.category,
      activeNavIndex: widget.navIndex,
      headerActions: [
        ForgeBadge(label: 'SOC 2 TYPE II', color: c.success),
        const SizedBox(width: 8),
        ForgeButton(
          label: 'Deploy Change',
          icon: Icons.bolt_rounded,
          compact: true,
          onTap: () => setState(() => _guardrailOn = true),
        ),
      ],
      body: ForgeSplitWorkspace(
        topBanner: Row(
          children: [
            ForgeInteractiveTabs(
              tabs: const ['Control Plane', 'Live Telemetry', 'Audit & Diff', 'FinOps Quota'],
              selectedIndex: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
            const Spacer(),
            SizedBox(
              width: 360,
              child: ForgeFilterStrip(
                filters: const ['All Pods', 'us-east-1', 'us-west-2', 'HIPAA / SOC 2'],
                selectedIndex: _filter,
                onChanged: (i) => setState(() => _filter = i),
              ),
            ),
          ],
        ),
        main: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: ForgeSparkKpiCard(
                    label: 'Active Throughput',
                    value: '${1420 + (meta.id * 9) % 900} req/m',
                    delta: '+${11 + (meta.id % 9)}%',
                    color: c.primary,
                    subtitle: 'US Multi-Region Mesh',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ForgeSparkKpiCard(
                    label: 'P95 Latency',
                    value: '${16 + (meta.id % 18)} ms',
                    delta: 'SLA OK',
                    color: c.success,
                    subtitle: 'Zero-Cold-Start Pool',
                    points: const [0.72, 0.65, 0.58, 0.52, 0.44, 0.39, 0.31],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ForgeSparkKpiCard(
                    label: 'Monthly Savings',
                    value: '\$${(118.4 + (meta.id % 64)).toStringAsFixed(1)}K',
                    delta: 'USD ROI',
                    color: c.warning,
                    subtitle: 'vs Baseline Manual Ops',
                    points: const [0.25, 0.34, 0.49, 0.61, 0.74, 0.82, 0.94],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ForgeCard(
              glowColor: c.primary,
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${meta.title} — ${meta.archetype}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.plusJakartaSans(
                                color: c.ink,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'Interactive telemetry canvas • Tap any node row below to inspect live state',
                              style: TextStyle(color: c.muted, fontSize: 11.5),
                            ),
                          ],
                        ),
                      ),
                      ForgeBadge(
                        label: _guardrailOn ? 'GUARDRAILS ARMED' : 'BYPASS',
                        color: _guardrailOn ? c.success : c.accent,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 205,
                    width: double.infinity,
                    child: CustomPaint(painter: forgePainterForId(meta.id, c)),
                  ),
                  const SizedBox(height: 14),
                  ForgeProgressRow(
                    label: '${meta.category} SLA & Policy Confidence',
                    value: _threshold,
                    color: c.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ForgeDataTable(
              columns: const ['WORKLOAD NODE', 'US REGION', 'P95 LATENCY', 'STATUS'],
              rows: rows,
              selectedRow: _selectedRow,
              onRowTap: (r) => setState(() => _selectedRow = r),
            ),
          ],
        ),
        inspector: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ForgeCard(
              elevated: true,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.tune_rounded, color: c.primary, size: 17),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Live Node Inspector',
                          style: GoogleFonts.plusJakartaSans(
                            color: c.ink,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      ForgeBadge(label: selected[3], color: c.success, small: true),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: c.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selected[0],
                          style: GoogleFonts.jetBrainsMono(
                            color: c.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Region: ${selected[1]}  •  Latency: ${selected[2]}',
                          style: TextStyle(color: c.muted, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  ForgeControlRow(
                    label: 'Strict Guardrails',
                    subtitle: 'Block unverified tool calls',
                    value: _guardrailOn,
                    onChanged: (v) => setState(() => _guardrailOn = v),
                  ),
                  Divider(height: 14, color: c.border),
                  ForgeControlRow(
                    label: 'Multi-Region Failover',
                    subtitle: 'Auto-route to us-west-2',
                    value: _autoFailover,
                    onChanged: (v) => setState(() => _autoFailover = v),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Confidence Gate', style: TextStyle(color: c.muted, fontSize: 11)),
                      Text(
                        '${(_threshold * 100).round()}%',
                        style: GoogleFonts.jetBrainsMono(
                          color: c.primary,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _threshold,
                    min: 0.50,
                    max: 0.99,
                    activeColor: c.primary,
                    onChanged: (v) => setState(() => _threshold = v),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: ForgeButton(
                          label: 'Run Audit',
                          compact: true,
                          onTap: () => setState(() => _selectedRow = (_selectedRow + 1) % rows.length),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ForgeButton(
                        label: 'Reset',
                        variant: ForgeButtonVariant.secondary,
                        compact: true,
                        onTap: () => setState(() => _threshold = 0.88),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            ForgeActivityFeed(
              items: [
                ('${meta.desktopCode} Snapshot', 'Verified in ${selected[1]}', 'OK', c.success),
                ('RBAC Token Check', 'Key rotation 14d left', 'PASS', c.primary),
                ('FinOps Budget Cap', '\$18,420 / \$25,000 USD', '74%', c.warning),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
