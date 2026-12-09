import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/agentforge_data.dart';
import '../../theme/agentforge_theme.dart';
import '../../widgets/agentforge_widgets.dart';

/// 011: Multi-Tenant Org Switcher
class Screen011 extends StatefulWidget {
  const Screen011({super.key});

  @override
  State<Screen011> createState() => _Screen011State();
}

class _Screen011State extends State<Screen011> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '011',
      title: 'Multi-Tenant Org Switcher',
      subtitle: '4 US Enterprise Workspaces',
      body: Column(
        children: AgentForgeData.usEnterprises.asMap().entries.map((e) {
          final idx = e.key;
          final org = e.value;
          final active = idx == _selected;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () => setState(() => _selected = idx),
              child: ForgeCard(
                borderColor: active ? c.primary : c.border,
                elevated: active,
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: (active ? c.primary : c.muted).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.apartment_rounded, color: active ? c.primary : c.muted, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(org['name'] as String, style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700)),
                          Text('${org['city']} • ${org['region']}', style: TextStyle(color: c.muted, fontSize: 11)),
                          const SizedBox(height: 4),
                          Text('${org['pods']} Pods • ${org['spend']}/mo', style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 11)),
                        ],
                      ),
                    ),
                    if (active) Icon(Icons.check_circle_rounded, color: c.success, size: 20),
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

/// 012: API Key & Rate-Tier Provisioning
class Screen012 extends StatefulWidget {
  const Screen012({super.key});

  @override
  State<Screen012> createState() => _Screen012State();
}

class _Screen012State extends State<Screen012> {
  bool _reveal = false;
  double _rpm = 2500;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '012',
      title: 'API Key & Rate-Tier',
      subtitle: 'Scoped Enterprise Credentials',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ForgeBadge(label: 'PROD-US-EAST', color: c.success, small: true),
                    TextButton(
                      onPressed: () => setState(() => _reveal = !_reveal),
                      child: Text(_reveal ? 'Mask Key' : 'Reveal Key', style: TextStyle(color: c.primary, fontSize: 12)),
                    ),
                  ],
                ),
                Text(
                  _reveal ? 'af_live_98a4f2c10e7b44d19f82b0c1' : 'af_live_••••••••••••••••••••b0c1',
                  style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 12.5, fontWeight: FontWeight.w600),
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
                    Expanded(child: Text('Rate Limit (RPM)', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600))),
                    Text('${_rpm.round()} req/min', style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 13, fontWeight: FontWeight.w700)),
                  ],
                ),
                Slider(
                  value: _rpm,
                  min: 500,
                  max: 10000,
                  divisions: 19,
                  activeColor: c.primary,
                  onChanged: (v) => setState(() => _rpm = v),
                ),
                Text('IP Allowlist: 198.51.100.0/24, 203.0.113.42', style: TextStyle(color: c.muted, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 013: Model Latency & Cost Benchmark Table
class Screen013 extends StatelessWidget {
  const Screen013({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '013',
      title: 'Model Benchmark Table',
      subtitle: 'US Latency & \$/1M Token Cost',
      body: Column(
        children: AgentForgeData.llmBenchmarks.map((m) {
          final score = m['score'] as double;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ForgeCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(m['model'] as String, style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700))),
                      ForgeBadge(label: m['ttft'] as String, color: c.primary, small: true),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('${m['provider']} • ${m['tps']} • Ctx ${m['ctx']}', style: TextStyle(color: c.muted, fontSize: 11)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('In ${m['costIn']} / Out ${m['costOut']}', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11.5)),
                      const Spacer(),
                      Text('${(score * 100).round()} pts', style: TextStyle(color: c.success, fontSize: 11.5, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: score,
                      minHeight: 5,
                      backgroundColor: c.border,
                      valueColor: AlwaysStoppedAnimation(c.success),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// 014: Quick-Deploy Workforce Templates
class Screen014 extends StatelessWidget {
  const Screen014({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final templates = [
      ('SOC 2 Evidence Automator', '6 Nodes', '\$4,200/mo saved', c.success),
      ('Inbound Lead Qualifier', '4 Nodes', '\$3,100/mo saved', c.primary),
      ('PR Security & Lint Reviewer', '5 Nodes', '\$5,800/mo saved', c.warning),
      ('HIPAA Claims Triage', '7 Nodes', '\$6,400/mo saved', c.primary),
    ];
    return ForgeMobileShell(
      screenCode: '014',
      title: 'Quick-Deploy Templates',
      subtitle: '1-Click Enterprise Blueprints',
      body: Column(
        children: templates.map((t) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ForgeCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t.$1, style: GoogleFonts.plusJakartaSans(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              ForgeBadge(label: t.$2, color: t.$4, small: true),
                              const SizedBox(width: 6),
                              Expanded(child: Text(t.$3, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: c.muted, fontSize: 11))),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const ForgeButton(label: 'Deploy', compact: true),
                  ],
                ),
              ),
            )).toList(),
      ),
    );
  }
}

/// 015: Workspace Activity Feed
class Screen015 extends StatelessWidget {
  const Screen015({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final events = [
      ('Policy Gate Passed', 'POD-SEC-02 • 10:42 AM EST', c.success),
      ('Router Weight Updated', 'GPT-5.2 -> 40% • 10:18 AM EST', c.primary),
      ('Variance Alert (\$142.00)', 'POD-FIN-04 • 09:55 AM EST', c.warning),
      ('SAML Metadata Rotated', 'Okta US • 08:30 AM EST', c.primary),
      ('Pod Paused by Quota', 'POD-OPS-07 • 07:12 AM EST', c.accent),
    ];
    return ForgeMobileShell(
      screenCode: '015',
      title: 'Workspace Activity Feed',
      subtitle: 'Immutable US Audit Stream',
      body: Column(
        children: events.map((ev) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ForgeCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(width: 8, height: 8, decoration: BoxDecoration(color: ev.$3, shape: BoxShape.circle)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ev.$1, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600)),
                          Text(ev.$2, style: TextStyle(color: c.muted, fontSize: 11)),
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

/// 016: Saved Hours & ROI Calculator
class Screen016 extends StatefulWidget {
  const Screen016({super.key});

  @override
  State<Screen016> createState() => _Screen016State();
}

class _Screen016State extends State<Screen016> {
  double _seats = 45;
  double _rate = 95;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final annualSavings = (_seats * 12 * 52 * 0.35 * _rate).round();
    return ForgeMobileShell(
      screenCode: '016',
      title: 'Saved Hours & ROI',
      subtitle: 'US Enterprise Value Simulator',
      body: Column(
        children: [
          ForgeCard(
            elevated: true,
            borderColor: c.success,
            child: Column(
              children: [
                Text('PROJECTED ANNUAL SAVINGS', style: TextStyle(color: c.muted, fontSize: 11, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('\$${(annualSavings / 1000).toStringAsFixed(1)}K USD', style: GoogleFonts.plusJakartaSans(color: c.success, fontSize: 28, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('Payback Period: 19 Days', style: TextStyle(color: c.ink, fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Team Size: ${_seats.round()} Operators', style: TextStyle(color: c.ink, fontSize: 12.5, fontWeight: FontWeight.w600)),
                Slider(value: _seats, min: 5, max: 250, activeColor: c.primary, onChanged: (v) => setState(() => _seats = v)),
                Text('Blended Hourly Rate: \$${_rate.round()}/hr', style: TextStyle(color: c.ink, fontSize: 12.5, fontWeight: FontWeight.w600)),
                Slider(value: _rate, min: 40, max: 220, activeColor: c.primary, onChanged: (v) => setState(() => _rate = v)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 017: Team Invitation & SSO/SAML Setup
class Screen017 extends StatelessWidget {
  const Screen017({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '017',
      title: 'SSO / SAML 2.0 Setup',
      subtitle: 'Okta • Azure AD • Google',
      trailing: ForgeBadge(label: 'Verified', color: c.success),
      body: Column(
        children: [
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ACS Consumer URL', style: TextStyle(color: c.muted, fontSize: 11)),
                const SizedBox(height: 4),
                Text('https://sso.agentforge.us/saml/acs/apex', style: GoogleFonts.jetBrainsMono(color: c.primary, fontSize: 11.5)),
                const SizedBox(height: 10),
                Text('Entity ID', style: TextStyle(color: c.muted, fontSize: 11)),
                const SizedBox(height: 4),
                Text('urn:ndroidhub:agentforge:apex-corp', style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 11.5)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pending Department Invites', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                ...['secops@apexrobotics.com (Auditor)', 'finops@apexrobotics.com (Operator)'].map(
                  (inv) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      children: [
                        Icon(Icons.mail_outline_rounded, size: 15, color: c.primary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(inv, style: TextStyle(color: c.ink, fontSize: 12))),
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

/// 018: Custom Domain & Sub-Workspace Manager
class Screen018 extends StatelessWidget {
  const Screen018({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '018',
      title: 'Custom Domain & DNS',
      subtitle: 'TLS 1.3 Automated Provisioning',
      body: Column(
        children: [
          ForgeCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text('orchestrate.apexrobotics.com', maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.jetBrainsMono(color: c.ink, fontSize: 12, fontWeight: FontWeight.w700))),
                    const SizedBox(width: 8),
                    ForgeBadge(label: 'TLS Active', color: c.success, small: true),
                  ],
                ),
                const SizedBox(height: 10),
                Text('CNAME  orchestrate  ->  edge.agentforge.us', style: GoogleFonts.jetBrainsMono(color: c.muted, fontSize: 11)),
                const SizedBox(height: 4),
                Text('TXT    _af-verify   ->  af_v1_9928a10f', style: GoogleFonts.jetBrainsMono(color: c.muted, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ForgeCard(
            child: Row(
              children: [
                Expanded(child: Text('Sub-Workspace: North America Prod', style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600))),
                ForgeBadge(label: 'Isolated', color: c.primary, small: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 019: Notification Digest Preferences
class Screen019 extends StatefulWidget {
  const Screen019({super.key});

  @override
  State<Screen019> createState() => _Screen019State();
}

class _Screen019State extends State<Screen019> {
  bool _slack = true;
  bool _pagerduty = true;
  bool _email = false;

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    return ForgeMobileShell(
      screenCode: '019',
      title: 'Notification Digests',
      subtitle: 'Slack • PagerDuty • Email',
      body: Column(
        children: [
          _channelTile('Slack #ops-alerts', 'Real-time threshold & SLA alerts', _slack, (v) => setState(() => _slack = v), c),
          _channelTile('PagerDuty US-East', 'P1 Kill-Switch & latency spikes', _pagerduty, (v) => setState(() => _pagerduty = v), c),
          _channelTile('Daily Executive Email', '08:00 AM EST summary digest', _email, (v) => setState(() => _email = v), c),
        ],
      ),
    );
  }

  Widget _channelTile(String title, String sub, bool val, ValueChanged<bool> onChanged, AgentForgeColors c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ForgeCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w600)),
                  Text(sub, style: TextStyle(color: c.muted, fontSize: 11.5)),
                ],
              ),
            ),
            Switch(value: val, activeThumbColor: c.primary, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}

/// 020: Onboarding Checklist & Interactive Tour
class Screen020 extends StatelessWidget {
  const Screen020({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AgentForgeColors.of(context);
    final steps = [
      ('Connect US Cloud Region', true),
      ('Configure Multi-LLM Router', true),
      ('Verify SOC 2 Type II Guardrails', true),
      ('Deploy First Department Pod', false),
      ('Enable FIDO2 Hardware Keys', false),
    ];
    return ForgeMobileShell(
      screenCode: '020',
      title: 'Onboarding Checklist',
      subtitle: '60% Workspace Readiness',
      body: Column(
        children: [
          ForgeCard(
            elevated: true,
            child: Row(
              children: [
                Text('3 / 5', style: GoogleFonts.plusJakartaSans(color: c.primary, fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Launch Readiness', style: TextStyle(color: c.ink, fontSize: 13.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(value: 0.6, backgroundColor: c.border, valueColor: AlwaysStoppedAnimation(c.primary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...steps.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ForgeCard(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(s.$2 ? Icons.check_circle_rounded : Icons.radio_button_unchecked, color: s.$2 ? c.success : c.muted, size: 18),
                      const SizedBox(width: 10),
                      Expanded(child: Text(s.$1, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w500))),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
