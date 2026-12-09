import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/agentforge_theme.dart';
import '../../widgets/agentforge_widgets.dart';

/// 086–100 Mobile Screens
class Screen086 extends StatelessWidget {
  const Screen086({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '086',
      title: 'Multi-Modal Capabilities',
      subtitle: 'Vision • Audio • PDF • Code',
      body: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: ['Vision OCR', 'PDF Tables', 'WAV/FLAC Audio', 'AST Code Diff'].map((m) => ForgeBadge(label: m, color: c.primary)).toList(),
      ),
    );
  }
}

class Screen087 extends StatelessWidget {
  const Screen087({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '087',
      title: 'Persona A/B Split-Test',
      subtitle: 'Variant B +12% Accuracy',
      body: Row(
        children: [
          Expanded(child: ForgeKpiTile(label: 'Variant A (v3.3)', value: '86.4%', delta: 'Baseline', deltaColor: c.muted)),
          const SizedBox(width: 10),
          Expanded(child: ForgeKpiTile(label: 'Variant B (v3.4)', value: '98.4%', delta: '+12.0%', deltaColor: c.success)),
        ],
      ),
    );
  }
}

class Screen088 extends StatelessWidget {
  const Screen088({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '088',
      title: 'Org Role Hierarchy',
      subtitle: 'Executive -> Division -> Pod',
      body: ForgeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ForgeBadge(label: 'VP of Operations', color: c.primary),
            const SizedBox(height: 8),
            Text('  └─ FinOps Supervisor Pod\n      ├─ ACH Reconciliation Unit\n      └─ IRS W-9 Compliance Unit', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 12, height: 1.6)),
          ],
        ),
      ),
    );
  }
}

class Screen089 extends StatelessWidget {
  const Screen089({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '089',
      title: 'Public Directory Card',
      subtitle: 'Internal Catalog Preview',
      body: ForgeCard(
        elevated: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ForgeBadge(label: 'VERIFIED • SOC 2 II', color: c.success, small: true),
            const SizedBox(height: 8),
            Text('Treasury Reconciliation Unit', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text('Reconciles Stripe, Chase Commercial, and NetSuite ledgers in real time.', style: TextStyle(color: c.muted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class Screen090 extends StatelessWidget {
  const Screen090({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '090',
      title: 'Prompt Compression',
      subtitle: '418 -> 264 Tokens (-36.8%)',
      body: ForgeKpiTile(label: 'Token Savings', value: '-36.8%', delta: '-\$412/mo', deltaColor: c.success, sparkline: const [418, 380, 340, 290, 264]),
    );
  }
}

class Screen091 extends StatelessWidget {
  const Screen091({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '091',
      title: 'Knowledge Gap Detector',
      subtitle: '2 Missing Corpus Docs',
      body: ForgeCard(
        borderColor: c.warning,
        child: Text('Missing: "2026 California CCPA Vendor Addendum.pdf" — 14 queries fell back to human review.', style: TextStyle(color: c.ink, fontSize: 12.5, height: 1.45)),
      ),
    );
  }
}

class Screen092 extends StatelessWidget {
  const Screen092({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '092',
      title: 'Feedback Loop Rules',
      subtitle: 'Continuous Rubric Tuning',
      body: ForgeCard(
        child: Text('Auto-promotes human-corrected outputs into Few-Shot Gold Set every Sunday at 02:00 AM EST.', style: TextStyle(color: c.ink, fontSize: 12.5, height: 1.45)),
      ),
    );
  }
}

class Screen093 extends StatelessWidget {
  const Screen093({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '093',
      title: 'Stakeholder Sign-Off',
      subtitle: 'Multi-Department Approval',
      body: Column(
        children: [
          ('Chief Information Security Officer', 'Approved', c.success),
          ('VP of Finance & Treasury', 'Approved', c.success),
          ('General Counsel (Legal)', 'Pending', c.warning),
        ].map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ForgeCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(child: Text(s.$1, style: TextStyle(color: c.ink, fontSize: 12.5, fontWeight: FontWeight.w600))),
                    ForgeBadge(label: s.$2, color: s.$3, small: true),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

class Screen094 extends StatelessWidget {
  const Screen094({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '094',
      title: 'Evaluation Rubric Builder',
      subtitle: 'Weighted Scoring Criteria',
      body: ForgeCard(
        child: Column(
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text('JSON Schema Validity', style: TextStyle(color: c.ink, fontSize: 13))), Text('40%', style: GoogleFonts.jetBrainsMono(color: c.primary, fontWeight: FontWeight.w700))]),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text('SOC 2 PII Compliance', style: TextStyle(color: c.ink, fontSize: 13))), Text('40%', style: GoogleFonts.jetBrainsMono(color: c.success, fontWeight: FontWeight.w700))]),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text('Latency < 400ms', style: TextStyle(color: c.ink, fontSize: 13))), Text('20%', style: GoogleFonts.jetBrainsMono(color: c.warning, fontWeight: FontWeight.w700))]),
          ],
        ),
      ),
    );
  }
}

class Screen095 extends StatelessWidget {
  const Screen095({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '095',
      title: 'Side-by-Side Playground',
      subtitle: '2 Units vs 1 Prompt',
      body: Column(
        children: [
          ForgeCard(child: Text('GPT-5.2 Unit: "Reconciled \$4,820.50 in 184ms."', style: TextStyle(color: c.ink, fontSize: 12.5))),
          const SizedBox(height: 10),
          ForgeCard(borderColor: c.primary, child: Text('Claude 4.5 Unit: "Reconciled \$4,820.50 + attached audit hash in 210ms."', style: TextStyle(color: c.ink, fontSize: 12.5))),
        ],
      ),
    );
  }
}

class Screen096 extends StatelessWidget {
  const Screen096({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '096',
      title: 'Roster Utilization Heatmap',
      subtitle: 'Avg Cluster Load: 72%',
      body: ForgeCard(
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 28,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 6, crossAxisSpacing: 6),
          itemBuilder: (_, i) => Container(
            decoration: BoxDecoration(color: c.success.withValues(alpha: 0.2 + ((i * 3) % 5) * 0.16), borderRadius: BorderRadius.circular(4)),
          ),
        ),
      ),
    );
  }
}

class Screen097 extends StatelessWidget {
  const Screen097({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '097',
      title: 'US Jurisdiction Filter',
      subtitle: 'Federal • CCPA • NYDFS',
      body: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: ['US Federal (FedRAMP)', 'California (CCPA/CPRA)', 'New York (NYDFS 500)', 'HIPAA HITECH'].map((j) => ForgeBadge(label: j, color: c.primary)).toList(),
      ),
    );
  }
}

class Screen098 extends StatelessWidget {
  const Screen098({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '098',
      title: 'Internal Chargeback',
      subtitle: 'Monthly USD Cost Allocation',
      body: Column(
        children: [
          ('Engineering Division', '\$8,420.00'),
          ('Finance & Treasury', '\$5,110.00'),
          ('Legal & Compliance', '\$4,890.00'),
        ].map((r) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ForgeCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(r.$1, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600))),
                    Text(r.$2, style: GoogleFonts.jetBrainsMono(color: c.primary, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

class Screen099 extends StatelessWidget {
  const Screen099({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '099',
      title: 'Batch JSON Import/Export',
      subtitle: '50 Persona Manifests Validated',
      body: ForgeCard(
        elevated: true,
        child: Text('{\n  "batch": "02",\n  "units": 50,\n  "schema": "agentforge/v2.4",\n  "status": "VALID"\n}', style: GoogleFonts.jetBrainsMono(color: c.success, fontSize: 12.5, height: 1.55)),
      ),
    );
  }
}

class Screen100 extends StatelessWidget {
  const Screen100({super.key});
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '100',
      title: 'Workforce Readiness',
      subtitle: 'Batch 02 Deployment Summary',
      body: ForgeCard(
        borderColor: c.success,
        elevated: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ForgeBadge(label: '100% READY FOR PROD', color: c.success),
            const SizedBox(height: 10),
            Text('50 Autonomous Personas Certified', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('All US compliance gates, FIDO2 keys, and fallback LLM routes verified.', style: TextStyle(color: c.muted, fontSize: 12.5)),
            const SizedBox(height: 14),
            const SizedBox(width: double.infinity, child: ForgeButton(label: 'Deploy Batch 02 Workforce', icon: Icons.rocket_launch_rounded)),
          ],
        ),
      ),
    );
  }
}
