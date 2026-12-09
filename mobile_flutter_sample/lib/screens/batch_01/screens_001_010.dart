import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/agentforge_data.dart';
import '../../painters/agentforge_painters.dart';
import '../../theme/agentforge_theme.dart';
import '../../widgets/agentforge_widgets.dart';

/// 001: Radial AI Workforce Splash
class Screen001 extends StatelessWidget {
  const Screen001({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return Scaffold(
      backgroundColor: c.canvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(child: ForgeBadge(label: '001 • CORE ENTRY', color: c.primary)),
                  const SizedBox(width: 8),
                  Flexible(child: ForgeBadge(label: 'US-EAST-1 LIVE', color: c.success)),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: 240,
                height: 240,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(240, 240),
                      painter: RadialWorkforcePainter(
                        primary: c.primary,
                        accent: c.accent,
                        success: c.success,
                        border: c.border,
                        surface: c.surface,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt_rounded, color: Colors.white, size: 22),
                        const SizedBox(height: 2),
                        Text(
                          '142',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'AgentForge OS',
                style: GoogleFonts.plusJakartaSans(
                  color: c.ink,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Autonomous Workforce & Multi-LLM Workflow Orchestrator for US Enterprise Teams.',
                textAlign: TextAlign.center,
                style: TextStyle(color: c.muted, fontSize: 13.5, height: 1.45),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ForgeCard(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Text('99.97%', style: GoogleFonts.plusJakartaSans(color: c.success, fontSize: 16, fontWeight: FontWeight.w700)),
                          Text('Uptime SLA', style: TextStyle(color: c.muted, fontSize: 11)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ForgeCard(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Text('\$148.2K', style: GoogleFonts.plusJakartaSans(color: c.primary, fontSize: 16, fontWeight: FontWeight.w700)),
                          Text('Monthly ROI', style: TextStyle(color: c.muted, fontSize: 11)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ForgeCard(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Text('SOC 2 II', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 16, fontWeight: FontWeight.w700)),
                          Text('Verified', style: TextStyle(color: c.muted, fontSize: 11)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const SizedBox(
                width: double.infinity,
                child: ForgeButton(
                  label: 'Launch Command Studio',
                  icon: Icons.arrow_forward_rounded,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 002: Enterprise Compliance Wizard
class Screen002 extends StatefulWidget {
  const Screen002({super.key});

  @override
  State<Screen002> createState() => _Screen002State();
}

class _Screen002State extends State<Screen002> {
  int _step = 1;
  final Map<String, bool> _controls = {
    'SOC 2 Type II Audit Trail': true,
    'HIPAA BAA Zero-Retention': true,
    'FedRAMP High Encryption (FIPS 140-3)': false,
    'US-Only Data Residency (us-east-1)': true,
    'SSN & PII Auto-Redaction Gate': true,
  };

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '002',
      title: 'Enterprise Compliance Wizard',
      subtitle: 'SOC 2 • HIPAA • US Residency',
      trailing: ForgeBadge(label: 'Step ${_step + 1}/3', color: c.primary),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(3, (i) {
              final active = i <= _step;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _step = i),
                  child: Container(
                    height: 6,
                    margin: EdgeInsets.only(right: i < 2 ? 6 : 0),
                    decoration: BoxDecoration(
                      color: active ? c.primary : c.border,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 14),
          ForgeCard(
            elevated: true,
            child: Row(
              children: [
                Icon(Icons.verified_user_outlined, color: c.success, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Regulatory Posture: Strict US', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 14, fontWeight: FontWeight.w700)),
                      Text('4 of 5 mandatory guardrails enforced before deployment.', style: TextStyle(color: c.muted, fontSize: 11.5)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ..._controls.entries.map((e) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.key, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                          Text(e.value ? 'Enforced across all pods' : 'Optional policy', style: TextStyle(color: c.muted, fontSize: 11)),
                        ],
                      ),
                    ),
                    Switch(
                      value: e.value,
                      activeThumbColor: c.primary,
                      onChanged: (v) => setState(() => _controls[e.key] = v),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ForgeButton(
                  label: 'Previous',
                  variant: ForgeButtonVariant.secondary,
                  onTap: () => setState(() => _step = (_step - 1).clamp(0, 2)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ForgeButton(
                  label: _step < 2 ? 'Next Step' : 'Seal Policy',
                  onTap: () => setState(() => _step = (_step + 1).clamp(0, 2)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 003: Multi-LLM Router
class Screen003 extends StatefulWidget {
  const Screen003({super.key});

  @override
  State<Screen003> createState() => _Screen003State();
}

class _Screen003State extends State<Screen003> {
  double _gpt = 40;
  double _claude = 35;
  double _gemini = 15;
  double _llama = 10;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '003',
      title: 'Multi-LLM Router',
      subtitle: 'Dynamic Traffic & Fallback Chain',
      trailing: ForgeBadge(label: 'Auto-Failover', color: c.success),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fallback Execution Chain', style: TextStyle(color: c.muted, fontSize: 11.5, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _nodeChip('1. GPT-5.2', c.primary),
                    Icon(Icons.arrow_forward, size: 14, color: c.muted),
                    _nodeChip('2. Claude 4.5', c.success),
                    Icon(Icons.arrow_forward, size: 14, color: c.muted),
                    _nodeChip('3. Gemini 2.5', c.warning),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _weightSlider('GPT-5.2 Turbo (OpenAI US)', _gpt, c.primary, (v) => setState(() => _gpt = v)),
          _weightSlider('Claude 4.5 Sonnet (Anthropic)', _claude, c.success, (v) => setState(() => _claude = v)),
          _weightSlider('Gemini 2.5 Pro (Google Cloud)', _gemini, c.warning, (v) => setState(() => _gemini = v)),
          _weightSlider('Llama 4 70B (AWS Bedrock)', _llama, c.accent, (v) => setState(() => _llama = v)),
        ],
      ),
    );
  }

  Widget _nodeChip(String label, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: color, fontSize: 10.5, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _weightSlider(String name, double val, Color color, ValueChanged<double> onChanged) {
    final c = AgentForgeColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ForgeCard(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(name, style: TextStyle(color: c.ink, fontSize: 12.5, fontWeight: FontWeight.w600))),
                Text('${val.round()}%', style: GoogleFonts.jetBrainsMono(color: color, fontSize: 12.5, fontWeight: FontWeight.w700)),
              ],
            ),
            Slider(value: val, min: 0, max: 100, activeColor: color, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}

/// 004: Executive Bento Command Center
class Screen004 extends StatelessWidget {
  const Screen004({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '004',
      title: 'Executive Command Center',
      subtitle: 'Apex Robotics Corp. • Q4',
      trailing: ForgeBadge(label: 'Healthy', color: c.success),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ForgeKpiTile(
                  label: 'Active Pods',
                  value: '142',
                  delta: '+14%',
                  deltaColor: c.success,
                  sparkline: const [92, 98, 105, 114, 126, 134, 142],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ForgeKpiTile(
                  label: 'Monthly Spend',
                  value: '\$18.4K',
                  delta: '-6.2%',
                  deltaColor: c.primary,
                  sparkline: const [22, 21, 20.4, 19.8, 19.1, 18.7, 18.4],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ForgeCard(
            child: Row(
              children: [
                SizedBox(
                  width: 82,
                  height: 82,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(82, 82),
                        painter: TelemetryGaugePainter(progress: 0.88, activeColor: c.primary, trackColor: c.border, strokeWidth: 8),
                      ),
                      Text('88%', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 16, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Autonomous SLA Attainment', style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 14, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text('1,284 tasks completed without human escalation in the last 24h.', style: TextStyle(color: c.muted, fontSize: 11.5)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ...AgentForgeData.workforcePods.take(3).map((pod) {
            final stColor = AgentForgeData.statusColor(pod['status'] as String, c.success, c.warning, c.accent, c.muted);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ForgeCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(pod['name'] as String, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                          Text('${pod['dept']} • ${pod['model']}', style: TextStyle(color: c.muted, fontSize: 11)),
                        ],
                      ),
                    ),
                    ForgeBadge(label: pod['status'] as String, color: stColor, small: true),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

/// 005: Autonomous Workforce Roster
class Screen005 extends StatefulWidget {
  const Screen005({super.key});

  @override
  State<Screen005> createState() => _Screen005State();
}

class _Screen005State extends State<Screen005> {
  String _filter = 'All';
  final Set<String> _paused = {'POD-OPS-07'};

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final filters = ['All', 'Engineering', 'Finance', 'Security', 'Legal'];
    final items = AgentForgeData.workforcePods.where((p) => _filter == 'All' || p['dept'] == _filter).toList();

    return ForgeMobileShell(
      screenCode: '005',
      title: 'Workforce Roster',
      subtitle: '${items.length} Specialized Pods',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters.map((f) {
                final sel = f == _filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(f),
                    selected: sel,
                    selectedColor: c.primary,
                    labelStyle: TextStyle(color: sel ? Colors.white : c.muted, fontSize: 12),
                    onSelected: (_) => setState(() => _filter = f),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          ...items.map((pod) {
            final code = pod['code'] as String;
            final isPaused = _paused.contains(code);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ForgeBadge(label: code, color: c.primary, small: true),
                        const Spacer(),
                        ForgeBadge(
                          label: isPaused ? 'Paused' : 'Active',
                          color: isPaused ? c.warning : c.success,
                          small: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(pod['name'] as String, style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 14, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('${pod['model']} • ${pod['tokens']} tokens • ${pod['cost']}', style: TextStyle(color: c.muted, fontSize: 11.5)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('SLA ${pod['sla']}', style: GoogleFonts.jetBrainsMono(color: c.success, fontSize: 11.5, fontWeight: FontWeight.w600)),
                        ForgeButton(
                          label: isPaused ? 'Resume' : 'Pause',
                          compact: true,
                          variant: isPaused ? ForgeButtonVariant.primary : ForgeButtonVariant.secondary,
                          onTap: () => setState(() {
                            if (isPaused) {
                              _paused.remove(code);
                            } else {
                              _paused.add(code);
                            }
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

/// 006: System Prompt Studio
class Screen006 extends StatefulWidget {
  const Screen006({super.key});

  @override
  State<Screen006> createState() => _Screen006State();
}

class _Screen006State extends State<Screen006> {
  double _temp = 0.25;
  int _version = 3;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '006',
      title: 'System Prompt Studio',
      subtitle: 'v$_version.4 • 418 tokens',
      trailing: ForgeBadge(label: 'PROD', color: c.success),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [1, 2, 3].map((v) {
              final sel = v == _version;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ForgeButton(
                  label: 'v$v.4',
                  compact: true,
                  variant: sel ? ForgeButtonVariant.primary : ForgeButtonVariant.secondary,
                  onTap: () => setState(() => _version = v),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          ForgeCard(
            elevated: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SYSTEM INSTRUCTION', style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 10.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(
                  'Role: US Treasury Reconciliation Unit\n'
                  'Region: {{aws_region}} | Policy: {{soc2_strict}}\n'
                  '1. Validate ACH batch totals against Chase ledger.\n'
                  '2. Flag variance > \$50.00 to #finops-escalations.\n'
                  '3. Never emit raw account numbers.',
                  style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11.5, height: 1.55),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Temperature', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                    Text(_temp.toStringAsFixed(2), style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 13, fontWeight: FontWeight.w700)),
                  ],
                ),
                Slider(value: _temp, min: 0, max: 1, activeColor: c.primary, onChanged: (v) => setState(() => _temp = v)),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ForgeBadge(label: '{{aws_region}}', color: c.primary, small: true),
                    ForgeBadge(label: '{{soc2_strict}}', color: c.success, small: true),
                    ForgeBadge(label: '{{ach_cutoff}}', color: c.warning, small: true),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 007: Natural-Language "Create a Workflow" Bar
class Screen007 extends StatelessWidget {
  const Screen007({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final nodes = [
      ('Trigger', 'Stripe Webhook: invoice.paid', Icons.bolt_rounded, c.primary),
      ('Enrich', 'Query NetSuite US Ledger', Icons.storage_rounded, c.warning),
      ('Verify', 'SOC 2 Variance Check (<\$50)', Icons.verified_outlined, c.success),
      ('Notify', 'Post Summary to Slack #finance', Icons.send_rounded, c.primary),
    ];

    return ForgeMobileShell(
      screenCode: '007',
      title: 'Create a Workflow',
      subtitle: 'Natural-Language DAG Composer',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ForgeCard(
            borderColor: c.primary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '"Every time a Stripe invoice is paid over \$1,000, reconcile with NetSuite and post to #finance."',
                  style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w500, height: 1.4),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(child: ForgeBadge(label: '4 Nodes Parsed', color: c.success, small: true)),
                    const SizedBox(width: 8),
                    const Flexible(child: ForgeButton(label: 'Compile DAG', compact: true, icon: Icons.auto_fix_high_rounded)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...nodes.asMap().entries.map((entry) {
            final idx = entry.key;
            final n = entry.value;
            return Column(
              children: [
                ForgeCard(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: n.$4.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(n.$3, color: n.$4, size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(n.$1, style: TextStyle(color: c.muted, fontSize: 10.5, fontWeight: FontWeight.w700)),
                            Text(n.$2, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (idx < nodes.length - 1) Container(width: 2, height: 14, color: c.border),
              ],
            );
          }),
        ],
      ),
    );
  }
}

/// 008: Autonomous Cron Scheduler
class Screen008 extends StatelessWidget {
  const Screen008({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '008',
      title: 'Autonomous Cron Scheduler',
      subtitle: 'America/New_York (EST)',
      trailing: ForgeBadge(label: '0 */4 * * *', color: c.primary),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('7×12 Execution Density Heatmap', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 42,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 5,
                    crossAxisSpacing: 5,
                  ),
                  itemBuilder: (_, i) {
                    final intensity = ((i * 7 + 3) % 5) / 4.0;
                    return Container(
                      decoration: BoxDecoration(
                        color: c.primary.withValues(alpha: 0.12 + intensity * 0.78),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Upcoming Trigger Windows', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                ...['04:00 AM EST — Treasury Sync', '08:00 AM EST — Executive Brief', '12:00 PM EST — SOC 2 Sweep'].map(
                  (t) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      children: [
                        Icon(Icons.schedule_rounded, size: 15, color: c.primary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(t, style: TextStyle(color: c.ink, fontSize: 12.5))),
                      ],
                    ),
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

/// 009: ⌘K Semantic Command Palette
class Screen009 extends StatelessWidget {
  const Screen009({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final commands = [
      ('Deploy Canary Pod', 'POD-ENG-01 • us-east-1', '⌘D'),
      ('Switch to Meridian FinTech', 'Enterprise Tenant', '⌘O'),
      ('Run SOC 2 Evidence Audit', 'Compliance Gate', '⌘A'),
      ('Open Emergency Kill-Switch', 'Crimson Interlock', '⌘⇧X'),
      ('Export Q4 Cost Ledger (CSV)', 'FinOps Reporting', '⌘E'),
    ];
    return ForgeMobileShell(
      screenCode: '009',
      title: 'Semantic Command Palette',
      subtitle: 'Instant Keyboard Navigation',
      body: Column(
        children: [
          ForgeCard(
            borderColor: c.primary,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.search, color: c.primary, size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text('deploy soc2 audit...', style: TextStyle(color: c.ink, fontSize: 13.5))),
                ForgeBadge(label: '⌘K', color: c.muted, small: true),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...commands.map((cmd) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ForgeCard(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(cmd.$1, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                            Text(cmd.$2, style: TextStyle(color: c.muted, fontSize: 11)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: c.elevated,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: c.border),
                        ),
                        child: Text(cmd.$3, style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

/// 010: RBAC Matrix
class Screen010 extends StatefulWidget {
  const Screen010({super.key});

  @override
  State<Screen010> createState() => _Screen010State();
}

class _Screen010State extends State<Screen010> {
  final List<List<bool>> _matrix = [
    [true, true, true, true],
    [true, true, true, false],
    [true, true, false, false],
    [true, false, false, false],
  ];

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final roles = ['Admin', 'Architect', 'Operator', 'Auditor'];
    final perms = ['Read', 'Run', 'Deploy', 'Billing'];

    return ForgeMobileShell(
      screenCode: '010',
      title: 'RBAC Permission Matrix',
      subtitle: 'Role-Based Access Control',
      trailing: ForgeBadge(label: 'Strict', color: c.success),
      body: ForgeCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                const SizedBox(width: 78),
                ...perms.map((p) => Expanded(
                      child: Text(p, textAlign: TextAlign.center, style: TextStyle(color: c.muted, fontSize: 11, fontWeight: FontWeight.w700)),
                    )),
              ],
            ),
            const Divider(),
            ...List.generate(roles.length, (r) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    SizedBox(
                      width: 78,
                      child: Text(roles[r], style: TextStyle(color: c.ink, fontSize: 12.5, fontWeight: FontWeight.w600)),
                    ),
                    ...List.generate(perms.length, (p) {
                      return Expanded(
                        child: Center(
                          child: Checkbox(
                            value: _matrix[r][p],
                            activeColor: c.primary,
                            onChanged: (v) => setState(() => _matrix[r][p] = v ?? false),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
