import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/agentforge_data.dart';
import '../../painters/agentforge_painters.dart';
import '../../theme/agentforge_theme.dart';
import '../../widgets/agentforge_widgets.dart';

/// 021: Live Workforce Heartbeat Wall
class Screen021 extends StatelessWidget {
  const Screen021({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '021',
      title: 'Live Heartbeat Wall',
      subtitle: 'Real-Time Pod Telemetry',
      trailing: ForgeBadge(label: '12ms Avg', color: c.success),
      body: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 8,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.25,
        ),
        itemBuilder: (_, i) {
          final ok = i != 5;
          final color = ok ? c.success : c.warning;
          return ForgeCard(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('POD-0${i + 1}', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11.5, fontWeight: FontWeight.w700)),
                    Text(ok ? '${11 + i * 2}ms' : '142ms', style: GoogleFonts.jetBrainsMono(color: color, fontSize: 10.5)),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  height: 36,
                  width: double.infinity,
                  child: CustomPaint(painter: HeartbeatEkgPainter(color: color, phase: i * 0.15)),
                ),
                const Spacer(),
                Text(ok ? 'Healthy' : 'Elevated', style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// 022: Active Session Queue
class Screen022 extends StatelessWidget {
  const Screen022({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final jobs = [
      ('JOB-9041', 'ACH Batch Reconciliation', 0.84, 'P0'),
      ('JOB-9042', 'HIPAA Redaction Sweep', 0.56, 'P1'),
      ('JOB-9043', 'GitHub PR Patch Triage', 0.31, 'P1'),
      ('JOB-9044', 'Q4 Vendor Contract Diff', 0.12, 'P2'),
    ];
    return ForgeMobileShell(
      screenCode: '022',
      title: 'Active Session Queue',
      subtitle: 'Concurrency: 18 / 32 Slots',
      body: Column(
        children: jobs.map((j) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(j.$1, style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 11.5, fontWeight: FontWeight.w700)),
                        ForgeBadge(label: j.$4, color: j.$4 == 'P0' ? c.accent : c.primary, small: true),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(j.$2, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: j.$3, backgroundColor: c.border, valueColor: AlwaysStoppedAnimation(c.primary)),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 023: Resource Quota Gauge
class Screen023 extends StatelessWidget {
  const Screen023({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final gauges = [
      ('Compute vCPU', 0.68, '68 / 100 Cores', c.primary),
      ('Vector Memory', 0.54, '270 / 500 GB', c.success),
      ('Monthly Tokens', 0.74, '37.1M / 50M', c.warning),
    ];
    return ForgeMobileShell(
      screenCode: '023',
      title: 'Resource Quota Gauge',
      subtitle: 'Cluster Capacity & Limits',
      body: Column(
        children: gauges.map((g) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                child: Row(
                  children: [
                    SizedBox(
                      width: 68,
                      height: 68,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(68, 68),
                            painter: TelemetryGaugePainter(progress: g.$2, activeColor: g.$4, trackColor: c.border, strokeWidth: 7),
                          ),
                          Text('${(g.$2 * 100).round()}%', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 13, fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(g.$1, style: TextStyle(color: c.ink, fontSize: 14, fontWeight: FontWeight.w700)),
                          Text(g.$3, style: TextStyle(color: c.muted, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 024: Skill Tag Taxonomy
class Screen024 extends StatelessWidget {
  const Screen024({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final domains = [
      ('FinOps & Treasury', ['ACH-Reconcile', 'Stripe-Audit', 'Tax-Nexus']),
      ('SecOps & Compliance', ['SOC2-Evidence', 'HIPAA-Redact', 'CVE-Patch']),
      ('DataOps & ETL', ['Snowflake-Sync', 'Vector-Index', 'Schema-Diff']),
    ];
    return ForgeMobileShell(
      screenCode: '024',
      title: 'Skill Tag Taxonomy',
      subtitle: 'Hierarchical Capability Tree',
      body: Column(
        children: domains.map((d) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(d.$1, style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: d.$2.map((tag) => ForgeBadge(label: tag, color: c.primary, small: true)).toList(),
                    ),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 025: Prompt Library & Snippets Vault
class Screen025 extends StatelessWidget {
  const Screen025({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final snippets = [
      ('SEC-01', 'PII/SSN Masking Guard', 'Regex + NER dual pass'),
      ('FIN-04', 'GAAP Variance Classifier', 'JSON strict schema'),
      ('ENG-09', 'PR Breaking Change Check', 'SemVer diff analyzer'),
      ('LEG-02', 'Indemnity Cap Extractor', 'US Delaware law'),
    ];
    return ForgeMobileShell(
      screenCode: '025',
      title: 'Prompt Snippets Vault',
      subtitle: 'Reusable Verified Blocks',
      body: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: snippets.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.92,
        ),
        itemBuilder: (_, i) {
          final s = snippets[i];
          return ForgeCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ForgeBadge(label: s.$1, color: c.primary, small: true),
                const SizedBox(height: 8),
                Text(s.$2, style: TextStyle(color: c.ink, fontSize: 12.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(s.$3, style: TextStyle(color: c.muted, fontSize: 11)),
                const Spacer(),
                Text('Copy Snippet →', style: TextStyle(color: c.primary, fontSize: 11, fontWeight: FontWeight.w600)),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// 026: Keyboard Shortcut Customizer
class Screen026 extends StatelessWidget {
  const Screen026({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final keys = [
      ('Open Semantic Palette', '⌘ + K'),
      ('Run Active Workflow', '⌘ + Enter'),
      ('Toggle Dark / Light Theme', '⌘ + ⇧ + L'),
      ('Emergency Pause All Pods', '⌘ + ⇧ + X'),
      ('Inspect Node Telemetry', '⌘ + I'),
    ];
    return ForgeMobileShell(
      screenCode: '026',
      title: 'Keyboard Shortcuts',
      subtitle: 'Keymap & Conflict Checker',
      body: Column(
        children: keys.map((k) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ForgeCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Expanded(child: Text(k.$1, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w500))),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: c.elevated, borderRadius: BorderRadius.circular(6), border: Border.all(color: c.border)),
                      child: Text(k.$2, style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 11, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 027: Global Search Results Hub
class Screen027 extends StatelessWidget {
  const Screen027({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '027',
      title: 'Global Search Hub',
      subtitle: '24 Matches for "SOC 2"',
      body: Column(
        children: [
          ForgeCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.search, color: c.primary, size: 18),
                const SizedBox(width: 8),
                Text('SOC 2', style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...['Workflow: SOC 2 Evidence Collector', 'Policy: SOC 2 Type II Retention', 'Report: Q4 Audit Readiness PDF'].map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ForgeCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.description_outlined, color: c.primary, size: 18),
                    const SizedBox(width: 10),
                    Expanded(child: Text(r, style: TextStyle(color: c.ink, fontSize: 12.5, fontWeight: FontWeight.w600))),
                    Icon(Icons.chevron_right, color: c.muted, size: 18),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 028: Favorites & Pinned Workflows
class Screen028 extends StatelessWidget {
  const Screen028({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '028',
      title: 'Pinned Workflows',
      subtitle: '1-Tap Production Triggers',
      body: Column(
        children: AgentForgeData.workforcePods.take(3).map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                child: Row(
                  children: [
                    Icon(Icons.push_pin_rounded, color: c.warning, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p['name'] as String, style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700)),
                          Text('Last run: 4m ago • SLA ${p['sla']}', style: TextStyle(color: c.muted, fontSize: 11)),
                        ],
                      ),
                    ),
                    const ForgeButton(label: 'Run', compact: true, icon: Icons.play_arrow_rounded),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 029: Workspace Storage & Artifact Quota
class Screen029 extends StatelessWidget {
  const Screen029({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '029',
      title: 'Storage & Artifact Quota',
      subtitle: '184.2 GB / 500 GB Used',
      body: Column(
        children: [
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Stacked Allocation', style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Row(
                    children: [
                      Expanded(flex: 42, child: Container(height: 14, color: c.primary)),
                      Expanded(flex: 28, child: Container(height: 14, color: c.success)),
                      Expanded(flex: 18, child: Container(height: 14, color: c.warning)),
                      Expanded(flex: 12, child: Container(height: 14, color: c.border)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text('• Vector Embeddings: 82.0 GB', style: TextStyle(color: c.ink, fontSize: 12)),
                Text('• Execution Artifacts: 54.1 GB', style: TextStyle(color: c.ink, fontSize: 12)),
                Text('• Immutable Audit Logs: 48.1 GB', style: TextStyle(color: c.ink, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 030: Quick Sandbox Playground
class Screen030 extends StatelessWidget {
  const Screen030({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '030',
      title: 'Quick Sandbox Playground',
      subtitle: 'GPT-5.2 Turbo • 184 ms',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ForgeCard(
            elevated: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('REQUEST JSON', style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 10.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(
                  '{\n  "pod": "POD-FIN-04",\n  "amount_usd": 4820.50,\n  "currency": "USD"\n}',
                  style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ForgeCard(
            borderColor: c.success,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('200 OK RESPONSE', style: GoogleFonts.jetBrainsMono(color: c.success, fontSize: 10.5, fontWeight: FontWeight.w700)),
                    Text('184 ms • 92 tok', style: GoogleFonts.jetBrainsMono(color: c.muted, fontSize: 10.5)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '{\n  "status": "reconciled",\n  "variance_usd": 0.00\n}',
                  style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
