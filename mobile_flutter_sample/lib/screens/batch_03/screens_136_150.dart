import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../painters/agentforge_painters.dart';
import '../../theme/agentforge_theme.dart';
import '../../widgets/agentforge_widgets.dart';

/// 136–150 Mobile Screens
class Screen136 extends StatelessWidget {
  const Screen136({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '136',
      title: 'Audit Checkpoint Node',
      subtitle: 'SOC 2 Evidence Tagging',
      body: ForgeCard(borderColor: c.success, child: Text('Writes immutable SHA-256 execution proof to S3 Object Lock.', style: TextStyle(color: c.ink, fontSize: 13))),
    );
  }
}

class Screen137 extends StatelessWidget {
  const Screen137({super.key});
  @override
  Widget build(BuildContext context) {
    return const ForgeMobileShell(
      screenCode: '137',
      title: 'Sub-Graph Publisher',
      subtitle: 'Internal Registry v2.1',
      body: ForgeCard(child: ForgeButton(label: 'Publish Sub-Graph Package', icon: Icons.publish_rounded)),
    );
  }
}

class Screen138 extends StatelessWidget {
  const Screen138({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '138',
      title: 'Canvas Pin Annotations',
      subtitle: '3 Spatial Review Comments',
      body: ForgeCard(child: Text('@FinOps-Lead: "Lower retry delay on Node #03 to 200ms before Q4 close."', style: TextStyle(color: c.ink, fontSize: 12.5))),
    );
  }
}

class Screen139 extends StatelessWidget {
  const Screen139({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '139',
      title: 'Quick-Connect Mode',
      subtitle: 'Keyboard Wire: Tab / ⌘E',
      body: ForgeCard(child: Text('Press Tab to jump nodes, ⌘E to wire an edge without touching the mouse.', style: TextStyle(color: c.ink, fontSize: 13))),
    );
  }
}

class Screen140 extends StatelessWidget {
  const Screen140({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '140',
      title: 'Bottleneck Highlighter',
      subtitle: 'Critical Path Flame View',
      body: ForgeCard(borderColor: c.accent, child: Text('Node #03 (NetSuite Lookup) accounts for 68% of total graph latency (1.4s).', style: TextStyle(color: c.ink, fontSize: 13))),
    );
  }
}

class Screen141 extends StatelessWidget {
  const Screen141({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '141',
      title: 'Hybrid SQL + LLM Flow',
      subtitle: 'Deterministic + Reasoning',
      body: ForgeCard(child: Text('1. Deterministic SQL Query -> 2. Python Validator -> 3. Claude 4.5 Summary', style: TextStyle(color: c.ink, fontSize: 12.5))),
    );
  }
}

class Screen142 extends StatelessWidget {
  const Screen142({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '142',
      title: 'State Machine (FSM)',
      subtitle: 'Transition Table View',
      body: ForgeCard(
        child: Text('INIT -> PARSED -> VERIFIED -> SETTLED\n(Error transitions -> DLQ_HOLD)', style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 12, height: 1.55)),
      ),
    );
  }
}

class Screen143 extends StatelessWidget {
  const Screen143({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '143',
      title: 'YAML / Python Code Sync',
      subtitle: 'Bi-Directional LangGraph Export',
      body: ForgeCard(
        elevated: true,
        child: Text('graph = StateGraph(FinOpsState)\ngraph.add_node("reconcile", pod_fin_04)\ngraph.set_entry_point("reconcile")', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11.5, height: 1.55)),
      ),
    );
  }
}

class Screen144 extends StatelessWidget {
  const Screen144({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '144',
      title: 'Canvas Memory Profiler',
      subtitle: 'Heap Footprint: 42.8 MB',
      body: ForgeKpiTile(label: 'Peak Graph Heap', value: '42.8 MB', delta: 'Optimal', deltaColor: c.success, sparkline: const [38, 40, 44, 43, 42.8]),
    );
  }
}

class Screen145 extends StatelessWidget {
  const Screen145({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '145',
      title: 'Canvas Promotion Gate',
      subtitle: 'Dev -> Staging -> Prod',
      body: ForgeCard(
        child: Row(
          children: [
            Expanded(child: ForgeBadge(label: 'Dev ✓', color: c.success)),
            const SizedBox(width: 6),
            Expanded(child: ForgeBadge(label: 'Staging ✓', color: c.success)),
            const SizedBox(width: 6),
            Expanded(child: ForgeBadge(label: 'Prod Ready', color: c.primary)),
          ],
        ),
      ),
    );
  }
}

class Screen146 extends StatelessWidget {
  const Screen146({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '146',
      title: 'Handoff Contract Validator',
      subtitle: 'Input/Output SLA Check',
      body: ForgeCard(borderColor: c.success, child: Text('All 12 inter-pod JSON contracts passed strict Draft-07 validation.', style: TextStyle(color: c.ink, fontSize: 13))),
    );
  }
}

class Screen147 extends StatelessWidget {
  const Screen147({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '147',
      title: 'Dependency Impact Graph',
      subtitle: 'Blast Radius: 4 Workflows',
      body: ForgeCard(child: Text('Modifying POD-FIN-04 impacts 4 downstream US Treasury workflows.', style: TextStyle(color: c.ink, fontSize: 13))),
    );
  }
}

class Screen148 extends StatefulWidget {
  const Screen148({super.key});
  @override
  State<Screen148> createState() => _Screen148State();
}

class _Screen148State extends State<Screen148> {
  bool _pulse = true;
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '148',
      title: 'Edge Telemetry Settings',
      subtitle: 'Live Packet Animation',
      body: ForgeCard(
        child: SwitchListTile(
          value: _pulse,
          activeThumbColor: c.primary,
          title: Text('Animate Live Token Pulses', style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w600)),
          onChanged: (v) => setState(() => _pulse = v),
        ),
      ),
    );
  }
}

class Screen149 extends StatelessWidget {
  const Screen149({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '149',
      title: 'Chaos Fault Injector',
      subtitle: '503 & Latency Resilience Test',
      body: ForgeCard(
        borderColor: c.accent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ForgeBadge(label: 'CHAOS SIMULATION', color: c.accent),
            const SizedBox(height: 8),
            Text('Inject 15% HTTP 503 on OpenAI US endpoint to verify Claude 4.5 failover.', style: TextStyle(color: c.ink, fontSize: 12.5)),
            const SizedBox(height: 12),
            const ForgeButton(label: 'Inject Fault (Staging)', variant: ForgeButtonVariant.danger, compact: true),
          ],
        ),
      ),
    );
  }
}

class Screen150 extends StatelessWidget {
  const Screen150({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '150',
      title: '300-Screen Architecture',
      subtitle: 'Batch 03 Final Readiness',
      body: ForgeCard(
        borderColor: c.success,
        elevated: true,
        child: Column(
          children: [
            SizedBox(
              width: 110,
              height: 110,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(size: const Size(110, 110), painter: TelemetryGaugePainter(progress: 1.0, activeColor: c.success, trackColor: c.border, strokeWidth: 9)),
                  Text('300', style: GoogleFonts.plusJakartaSans(color: c.success, fontSize: 22, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text('150 Mobile + 150 Desktop Screens Verified', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text('AgentForge OS • NdroidHub Studio', style: TextStyle(color: c.muted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
