import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../painters/agentforge_painters.dart';
import '../../theme/agentforge_theme.dart';
import '../../widgets/agentforge_widgets.dart';

/// 051: Role Blueprint Wizard
class Screen051 extends StatefulWidget {
  const Screen051({super.key});
  @override
  State<Screen051> createState() => _Screen051State();
}

class _Screen051State extends State<Screen051> {
  int _step = 0;
  String _dept = 'FinOps';

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '051',
      title: 'Role Blueprint Wizard',
      subtitle: 'Step ${_step + 1} of 3 • US Enterprise',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(3, (i) => Expanded(
                  child: Container(
                    height: 6,
                    margin: EdgeInsets.only(right: i < 2 ? 6 : 0),
                    decoration: BoxDecoration(color: i <= _step ? c.primary : c.border, borderRadius: BorderRadius.circular(999)),
                  ),
                )),
          ),
          const SizedBox(height: 14),
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Select Target Division', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ['FinOps', 'SecOps', 'Engineering', 'Legal', 'Clinical'].map((d) {
                    final sel = d == _dept;
                    return ChoiceChip(
                      label: Text(d),
                      selected: sel,
                      selectedColor: c.primary,
                      labelStyle: TextStyle(color: sel ? Colors.white : c.muted, fontSize: 12),
                      onSelected: (_) => setState(() => _dept = d),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ForgeCard(
            elevated: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ForgeBadge(label: '$_dept Blueprint Ready', color: c.success, small: true),
                const SizedBox(height: 8),
                Text('Includes pre-bound SOC 2 audit logging, \$500/mo budget cap, and US-East-1 VPC routing.', style: TextStyle(color: c.muted, fontSize: 12, height: 1.45)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: ForgeButton(label: 'Back', variant: ForgeButtonVariant.secondary, onTap: () => setState(() => _step = (_step - 1).clamp(0, 2)))),
              const SizedBox(width: 10),
              Expanded(child: ForgeButton(label: _step < 2 ? 'Continue' : 'Hire Unit', onTap: () => setState(() => _step = (_step + 1).clamp(0, 2)))),
            ],
          ),
        ],
      ),
    );
  }
}

/// 052: Cognitive Profile & Reasoning Depth Matrix
class Screen052 extends StatefulWidget {
  const Screen052({super.key});
  @override
  State<Screen052> createState() => _Screen052State();
}

class _Screen052State extends State<Screen052> {
  String _mode = 'Deep Chain';

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final modes = [
      ('Fast Reflex', '120ms • \$0.004/run', 'Single-pass classification & routing'),
      ('Balanced', '480ms • \$0.015/run', '2-step verification with schema check'),
      ('Deep Chain', '2.1s • \$0.048/run', 'Multi-branch tree-of-thought synthesis'),
    ];
    return ForgeMobileShell(
      screenCode: '052',
      title: 'Cognitive Depth Matrix',
      subtitle: 'Reasoning Effort & Cost Profile',
      body: Column(
        children: modes.map((m) {
          final sel = m.$1 == _mode;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () => setState(() => _mode = m.$1),
              child: ForgeCard(
                borderColor: sel ? c.primary : c.border,
                elevated: sel,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(m.$1, style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 14, fontWeight: FontWeight.w700))),
                        ForgeBadge(label: m.$2, color: sel ? c.primary : c.muted, small: true),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(m.$3, style: TextStyle(color: c.muted, fontSize: 12)),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// 053: System Prompt Variable & Jinja/Mustache Injector
class Screen053 extends StatelessWidget {
  const Screen053({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '053',
      title: 'Variable Injector',
      subtitle: 'Jinja2 / Mustache Bindings',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ForgeCard(
            elevated: true,
            child: Text(
              '{% if env == "prod" %}\n'
              '  Enforce {{soc2_policy}} on {{tenant_id}}\n'
              '{% endif %}',
              style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 12, height: 1.55),
            ),
          ),
          const SizedBox(height: 12),
          ...[('{{tenant_id}}', 'meridian_fintech_ny'), ('{{soc2_policy}}', 'STRICT_US_ONLY'), ('{{max_usd}}', '500.00')].map(
            (v) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ForgeCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(child: Text(v.$1, style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 12, fontWeight: FontWeight.w700))),
                    Text(v.$2, style: GoogleFonts.jetBrainsMono(color: c.muted, fontSize: 11.5)),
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

/// 054: Persona Voice/Tone Calibration Pad
class Screen054 extends StatefulWidget {
  const Screen054({super.key});
  @override
  State<Screen054> createState() => _Screen054State();
}

class _Screen054State extends State<Screen054> {
  double _formality = 0.8;
  double _conciseness = 0.65;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '054',
      title: 'Voice & Tone Calibration',
      subtitle: 'Executive Communication Style',
      body: Column(
        children: [
          ForgeCard(
            elevated: true,
            child: Column(
              children: [
                Text('Active Tone: Crisp Boardroom', style: GoogleFonts.plusJakartaSans(color: c.primary, fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('"Variance of \$42.10 detected on Batch #881. Auto-reconciled per Policy FIN-04."', textAlign: TextAlign.center, style: TextStyle(color: c.ink, fontSize: 12, fontStyle: FontStyle.italic)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ForgeCard(
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Formality', style: TextStyle(color: c.ink, fontSize: 12.5)), Text('${(_formality * 100).round()}%', style: GoogleFonts.jetBrainsMono(color: c.primary))]),
                Slider(value: _formality, activeColor: c.primary, onChanged: (v) => setState(() => _formality = v)),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Conciseness', style: TextStyle(color: c.ink, fontSize: 12.5)), Text('${(_conciseness * 100).round()}%', style: GoogleFonts.jetBrainsMono(color: c.success))]),
                Slider(value: _conciseness, activeColor: c.success, onChanged: (v) => setState(() => _conciseness = v)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 055: Domain Expertise Skill Tree
class Screen055 extends StatelessWidget {
  const Screen055({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final branches = [
      ('Coding & Infra', ['Rust', 'TypeScript', 'Terraform', 'K8s']),
      ('Legal & Compliance', ['MSA Redline', 'SOC 2 II', 'CCPA', 'HIPAA']),
      ('FinOps & Treasury', ['GAAP', 'ACH Batch', 'IRS W-9', 'NetSuite']),
      ('Bio & Clinical', ['HL7 FHIR', 'ICD-10', 'FDA 21 CFR']),
    ];
    return ForgeMobileShell(
      screenCode: '055',
      title: 'Domain Skill Tree',
      subtitle: '4 Enterprise Specializations',
      body: Column(
        children: branches.map((b) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(b.$1, style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: b.$2.map((s) => ForgeBadge(label: s, color: c.primary, small: true)).toList(),
                    ),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 056: Few-Shot Example Pair Builder
class Screen056 extends StatelessWidget {
  const Screen056({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '056',
      title: 'Few-Shot Pair Builder',
      subtitle: '3 Verified Gold Examples',
      body: Column(
        children: [
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ForgeBadge(label: 'EXAMPLE #1 • INPUT', color: c.primary, small: true),
                const SizedBox(height: 6),
                Text('Invoice #4921 from Cascade Logistics (\$1,240.00)', style: TextStyle(color: c.ink, fontSize: 12.5)),
                const Divider(height: 18),
                ForgeBadge(label: 'EXPECTED JSON OUTPUT', color: c.success, small: true),
                const SizedBox(height: 6),
                Text('{"vendor": "Cascade Logistics", "usd": 1240.00, "approved": true}', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11.5)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const SizedBox(width: double.infinity, child: ForgeButton(label: 'Add Few-Shot Pair', icon: Icons.add_rounded)),
        ],
      ),
    );
  }
}

/// 057: Negative Constraint & Refusal Policy Editor
class Screen057 extends StatefulWidget {
  const Screen057({super.key});
  @override
  State<Screen057> createState() => _Screen057State();
}

class _Screen057State extends State<Screen057> {
  bool _blockSsn = true;
  bool _blockWire = true;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '057',
      title: 'Refusal Policy Editor',
      subtitle: 'Hard Negative Constraints',
      body: Column(
        children: [
          ForgeCard(
            borderColor: c.accent,
            child: SwitchListTile(
              value: _blockSsn,
              activeThumbColor: c.accent,
              title: Text('Refuse Raw SSN / EIN Emission', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
              onChanged: (v) => setState(() => _blockSsn = v),
            ),
          ),
          const SizedBox(height: 10),
          ForgeCard(
            borderColor: c.accent,
            child: SwitchListTile(
              value: _blockWire,
              activeThumbColor: c.accent,
              title: Text('Block Unverified Wire Transfers > \$10K', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
              onChanged: (v) => setState(() => _blockWire = v),
            ),
          ),
        ],
      ),
    );
  }
}

/// 058: Unit Visual Identity Customizer
class Screen058 extends StatefulWidget {
  const Screen058({super.key});
  @override
  State<Screen058> createState() => _Screen058State();
}

class _Screen058State extends State<Screen058> {
  int _colorIdx = 0;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final colors = [c.primary, c.success, c.warning, c.accent];
    final active = colors[_colorIdx];
    return ForgeMobileShell(
      screenCode: '058',
      title: 'Unit Visual Identity',
      subtitle: 'Monogram & Badge Accent',
      body: ForgeCard(
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(color: active.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(18), border: Border.all(color: active, width: 2)),
              child: Center(child: Text('FN4', style: GoogleFonts.plusJakartaSans(color: active, fontSize: 22, fontWeight: FontWeight.w800))),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: colors.asMap().entries.map((e) => GestureDetector(
                    onTap: () => setState(() => _colorIdx = e.key),
                    child: Container(
                      width: 28,
                      height: 28,
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(color: e.value, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: e.key == _colorIdx ? 2.5 : 0)),
                    ),
                  )).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

/// 059: Autonomy-Level Slider
class Screen059 extends StatefulWidget {
  const Screen059({super.key});
  @override
  State<Screen059> createState() => _Screen059State();
}

class _Screen059State extends State<Screen059> {
  double _level = 1;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final labels = ['Copilot (Human Approves)', 'Supervised (Guardrails)', 'Full Autonomous'];
    return ForgeMobileShell(
      screenCode: '059',
      title: 'Autonomy-Level Slider',
      subtitle: 'Execution Authority Dial',
      body: ForgeCard(
        child: Column(
          children: [
            ForgeBadge(label: labels[_level.round()], color: _level == 2 ? c.warning : c.primary),
            const SizedBox(height: 12),
            Slider(value: _level, min: 0, max: 2, divisions: 2, activeColor: c.primary, onChanged: (v) => setState(() => _level = v)),
            Text('Controls whether POD-FIN-04 can commit ledger entries without manual sign-off.', textAlign: TextAlign.center, style: TextStyle(color: c.muted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

/// 060: Multi-Language & Locale Persona Adapter
class Screen060 extends StatelessWidget {
  const Screen060({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final locales = [
      ('en-US', 'English (United States)', '\$ USD • MM/DD/YYYY', true),
      ('es-US', 'Spanish (US Regional)', '\$ USD • MM/DD/YYYY', true),
      ('fr-CA', 'French (North America)', '\$ USD/CAD • ISO-8601', false),
    ];
    return ForgeMobileShell(
      screenCode: '060',
      title: 'Locale Persona Adapter',
      subtitle: 'Currency & Date Normalization',
      body: Column(
        children: locales.map((l) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                child: Row(
                  children: [
                    ForgeBadge(label: l.$1, color: c.primary, small: true),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.$2, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                          Text(l.$3, style: TextStyle(color: c.muted, fontSize: 11)),
                        ],
                      ),
                    ),
                    Icon(l.$4 ? Icons.check_circle : Icons.radio_button_unchecked, color: l.$4 ? c.success : c.muted, size: 18),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 061: Capability Benchmark Radar Chart
class Screen061 extends StatelessWidget {
  const Screen061({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '061',
      title: 'Capability Radar Chart',
      subtitle: '6-Axis Benchmark Profile',
      body: ForgeCard(
        child: Column(
          children: [
            SizedBox(
              width: 210,
              height: 210,
              child: CustomPaint(
                painter: RadarCapabilityPainter(scores: const [0.92, 0.85, 0.96, 0.78, 0.88, 0.90], primary: c.primary, border: c.border),
              ),
            ),
            const SizedBox(height: 10),
            Text('Reasoning 92 • Code 85 • Compliance 96 • Speed 78 • FinOps 88 • Tooling 90', textAlign: TextAlign.center, style: TextStyle(color: c.muted, fontSize: 11.5)),
          ],
        ),
      ),
    );
  }
}

/// 062: Sub-Unit Delegation Permissions
class Screen062 extends StatefulWidget {
  const Screen062({super.key});
  @override
  State<Screen062> createState() => _Screen062State();
}

class _Screen062State extends State<Screen062> {
  bool _allowSub = true;
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '062',
      title: 'Delegation Permissions',
      subtitle: 'Max Depth: 2 Hops',
      body: ForgeCard(
        child: Column(
          children: [
            SwitchListTile(
              value: _allowSub,
              activeThumbColor: c.primary,
              title: Text('Allow Child Pod Spawning', style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w600)),
              subtitle: Text('Capped at 4 concurrent sub-tasks per run', style: TextStyle(color: c.muted, fontSize: 11.5)),
              onChanged: (v) => setState(() => _allowSub = v),
            ),
          ],
        ),
      ),
    );
  }
}

/// 063: Tool Access Whitelist per Persona
class Screen063 extends StatelessWidget {
  const Screen063({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final tools = [
      ('NetSuite Read-Only API', true),
      ('Stripe Invoice Webhook', true),
      ('Production Shell Exec', false),
      ('Slack #finops-alerts', true),
    ];
    return ForgeMobileShell(
      screenCode: '063',
      title: 'Tool Access Whitelist',
      subtitle: 'Least-Privilege Connectors',
      body: Column(
        children: tools.map((t) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ForgeCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(child: Text(t.$1, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600))),
                    ForgeBadge(label: t.$2 ? 'Allowed' : 'Blocked', color: t.$2 ? c.success : c.accent, small: true),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 064: Memory Retention & Forgetting Curve Policy
class Screen064 extends StatefulWidget {
  const Screen064({super.key});
  @override
  State<Screen064> createState() => _Screen064State();
}

class _Screen064State extends State<Screen064> {
  double _days = 30;
  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '064',
      title: 'Memory Retention Policy',
      subtitle: 'HIPAA / CCPA TTL Decay',
      body: ForgeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text('Episodic Vector TTL', style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w600))),
                Text('${_days.round()} Days', style: GoogleFonts.jetBrainsMono(color: c.primary, fontWeight: FontWeight.w700)),
              ],
            ),
            Slider(value: _days, min: 1, max: 365, activeColor: c.primary, onChanged: (v) => setState(() => _days = v)),
            Text('Auto-purges PII embeddings after ${_days.round()} days.', style: TextStyle(color: c.muted, fontSize: 11.5)),
          ],
        ),
      ),
    );
  }
}

/// 065: Context Window Budget Splitter
class Screen065 extends StatelessWidget {
  const Screen065({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '065',
      title: 'Context Budget Splitter',
      subtitle: '128K Token Window Allocation',
      body: ForgeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Row(
                children: [
                  Expanded(flex: 15, child: Container(height: 16, color: c.primary)),
                  Expanded(flex: 55, child: Container(height: 16, color: c.success)),
                  Expanded(flex: 30, child: Container(height: 16, color: c.warning)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text('• System Instructions: 19.2K (15%)', style: TextStyle(color: c.ink, fontSize: 12.5)),
            Text('• RAG Enterprise Corpus: 70.4K (55%)', style: TextStyle(color: c.ink, fontSize: 12.5)),
            Text('• Turn History Buffer: 38.4K (30%)', style: TextStyle(color: c.ink, fontSize: 12.5)),
          ],
        ),
      ),
    );
  }
}
