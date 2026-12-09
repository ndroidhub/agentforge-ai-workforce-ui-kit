import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../painters/agentforge_painters.dart';
import '../../theme/agentforge_theme.dart';
import '../../widgets/agentforge_widgets.dart';

/// 101–115 Mobile Screens
class Screen101 extends StatelessWidget {
  const Screen101({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '101',
      title: 'Multi-Unit DAG Canvas',
      subtitle: '4 Active Nodes • Minimap',
      trailing: ForgeBadge(label: 'Zoom 100%', color: c.primary),
      body: Column(
        children: [
          ForgeCard(
            elevated: true,
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: CustomPaint(
                painter: DagTopologyPainter(
                  primary: c.primary,
                  success: c.success,
                  warning: c.warning,
                  accent: c.accent,
                  border: c.border,
                  surface: c.surface,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ForgeCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text('Critical Path: 412 ms', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600))),
                ForgeBadge(label: 'No Cycles', color: c.success, small: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Screen102 extends StatelessWidget {
  const Screen102({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '102',
      title: 'Supervisor Delegation Tree',
      subtitle: '1 Supervisor -> 3 Worker Units',
      body: ForgeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ForgeBadge(label: 'SUPERVISOR: FINOPS-LEAD', color: c.primary),
            const SizedBox(height: 10),
            Text('  ├─ Worker 1: Stripe Invoice Parser\n  ├─ Worker 2: Chase ACH Verifier\n  └─ Worker 3: NetSuite Ledger Poster', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 12, height: 1.65)),
          ],
        ),
      ),
    );
  }
}

class Screen103 extends StatelessWidget {
  const Screen103({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '103',
      title: 'Conditional IF/ELSE Router',
      subtitle: 'Confidence Threshold Branching',
      body: Column(
        children: [
          ForgeCard(
            elevated: true,
            child: SizedBox(
              height: 150,
              width: double.infinity,
              child: CustomPaint(painter: BranchFlowPainter(primary: c.primary, success: c.success, accent: c.accent, surface: c.surface)),
            ),
          ),
          const SizedBox(height: 10),
          ForgeCard(child: Text('IF confidence >= 0.90 -> Auto-Commit\nELSE IF >= 0.70 -> Peer Review\nELSE -> Human Escalation', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 12, height: 1.55))),
        ],
      ),
    );
  }
}

class Screen104 extends StatelessWidget {
  const Screen104({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '104',
      title: 'Parallel Fan-Out & Join',
      subtitle: '3-Way Concurrent Barrier',
      body: ForgeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Barrier Mode: WAIT_ALL (Timeout 15s)', style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            ...[('Branch A: SEC-02', 1.0, c.success), ('Branch B: FIN-04', 0.82, c.primary), ('Branch C: LEG-03', 0.64, c.warning)].map(
              (b) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(b.$1, style: TextStyle(color: c.muted, fontSize: 11.5)),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(value: b.$2, backgroundColor: c.border, valueColor: AlwaysStoppedAnimation(b.$3)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Screen105 extends StatefulWidget {
  const Screen105({super.key});
  @override
  State<Screen105> createState() => _Screen105State();
}

class _Screen105State extends State<Screen105> {
  double _maxIter = 5;
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '105',
      title: 'Recursive Loop Controller',
      subtitle: 'Infinite-Loop Safety Guard',
      body: ForgeCard(
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text('Max Iterations', style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w600))), Text('${_maxIter.round()}x', style: GoogleFonts.jetBrainsMono(color: c.primary, fontWeight: FontWeight.w700))]),
            Slider(value: _maxIter, min: 1, max: 20, divisions: 19, activeColor: c.primary, onChanged: (v) => setState(() => _maxIter = v)),
          ],
        ),
      ),
    );
  }
}

class Screen106 extends StatelessWidget {
  const Screen106({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '106',
      title: 'Sub-Workflow Encapsulator',
      subtitle: 'Reusable Module: soc2-pii-gate',
      body: ForgeCard(
        borderColor: c.primary,
        child: Text('Encapsulates 6 internal nodes into 1 reusable versioned block (v2.1.0).', style: TextStyle(color: c.ink, fontSize: 13, height: 1.45)),
      ),
    );
  }
}

class Screen107 extends StatelessWidget {
  const Screen107({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '107',
      title: 'Event-Driven Trigger Node',
      subtitle: 'Kafka / Stripe Webhook Ingress',
      body: ForgeCard(
        child: Text('Topic: us.finops.invoices.paid • Consumer Group: af-prod-01', style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 12, height: 1.5)),
      ),
    );
  }
}

class Screen108 extends StatelessWidget {
  const Screen108({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '108',
      title: 'State Reducer & Blackboard',
      subtitle: 'Shared Graph Memory',
      body: ForgeCard(
        elevated: true,
        child: Text('{\n  "batch_id": "ACH-9921",\n  "verified_usd": 18420.00,\n  "approvals": 2\n}', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 12, height: 1.55)),
      ),
    );
  }
}

class Screen109 extends StatelessWidget {
  const Screen109({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '109',
      title: 'Edge Payload Transformer',
      subtitle: 'JQ / JSONPath Mapping',
      body: ForgeCard(
        child: Text('.data.object.amount_paid / 100 | round', style: GoogleFonts.jetBrainsMono(color: c.success, fontSize: 12.5, fontWeight: FontWeight.w600)),
      ),
    );
  }
}

class Screen110 extends StatelessWidget {
  const Screen110({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '110',
      title: 'Dead-Letter & Fallback',
      subtitle: 'DLQ Recovery Wiring',
      body: ForgeCard(
        borderColor: c.accent,
        child: Text('On 3x retry failure -> Route payload to AWS SQS us-east-1-dlq + alert #sre-oncall.', style: TextStyle(color: c.ink, fontSize: 12.5, height: 1.45)),
      ),
    );
  }
}

class Screen111 extends StatelessWidget {
  const Screen111({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '111',
      title: 'Human-Gate Checkpoint',
      subtitle: 'Approval Required (> \$5,000)',
      body: ForgeCard(
        borderColor: c.warning,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ForgeBadge(label: 'AWAITING SIGN-OFF', color: c.warning),
            const SizedBox(height: 10),
            Text('Batch #4410 (\$14,200.00 USD) paused at Human-Gate.', style: TextStyle(color: c.ink, fontSize: 13)),
            const SizedBox(height: 12),
            const Row(children: [Expanded(child: ForgeButton(label: 'Approve', compact: true)), SizedBox(width: 8), Expanded(child: ForgeButton(label: 'Reject', variant: ForgeButtonVariant.danger, compact: true))]),
          ],
        ),
      ),
    );
  }
}

class Screen112 extends StatelessWidget {
  const Screen112({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '112',
      title: 'Dynamic Map-Reduce Spawner',
      subtitle: 'Elastic Shard Fan-Out',
      body: ForgeKpiTile(label: 'Active Map Shards', value: '32', delta: 'Auto-Scaled', deltaColor: c.primary, sparkline: const [4, 8, 16, 24, 32]),
    );
  }
}

class Screen113 extends StatelessWidget {
  const Screen113({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '113',
      title: 'Timeout & SLA Deadline',
      subtitle: 'Edge Execution Guard',
      body: ForgeCard(child: Text('Hard Edge Deadline: 4,500 ms -> Fallback to Llama 4 70B fast path.', style: TextStyle(color: c.ink, fontSize: 13))),
    );
  }
}

class Screen114 extends StatelessWidget {
  const Screen114({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '114',
      title: 'Graph Cycle Linter',
      subtitle: 'Static Topology Validation',
      body: ForgeCard(
        borderColor: c.success,
        child: Row(
          children: [
            Icon(Icons.check_circle, color: c.success),
            const SizedBox(width: 10),
            Expanded(child: Text('0 Cycles, 0 Orphan Nodes, 100% Schema Match.', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600))),
          ],
        ),
      ),
    );
  }
}

class Screen115 extends StatelessWidget {
  const Screen115({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '115',
      title: 'Node Palette Drawer',
      subtitle: 'Drag-and-Drop Components',
      body: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: ['LLM Step', 'IF/ELSE Gate', 'HTTP Webhook', 'SQL Query', 'Human Sign-Off', 'DLQ Sink'].map((n) => ForgeBadge(label: n, color: c.primary)).toList(),
      ),
    );
  }
}
