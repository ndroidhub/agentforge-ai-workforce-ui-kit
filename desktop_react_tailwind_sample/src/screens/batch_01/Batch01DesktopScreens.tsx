import React, { useState } from 'react';
import { AlertTriangle, CheckCircle2, Cpu, ShieldCheck, Zap } from 'lucide-react';
import { DesktopShell } from '../../components/DesktopShell';
import { BATCH_01_SCREENS, US_ENTERPRISES, WORKFORCE_PODS } from '../../data/agentforgeData';

interface ScreenProps {
  id: number;
  isDark: boolean;
  onToggleTheme: () => void;
}

export const Batch01DesktopScreen: React.FC<ScreenProps> = ({ id, isDark, onToggleTheme }) => {
  const meta = BATCH_01_SCREENS[id - 1] ?? BATCH_01_SCREENS[0];
  const [sliderVal, setSliderVal] = useState(40);
  const [seats, setSeats] = useState(45);

  const renderBody = () => {
    if (id === 1) {
      return (
        <div className="grid grid-cols-12 gap-6 items-center">
          <div className="col-span-6 rounded-2xl border border-af-light-border bg-af-light-surface p-7 dark:border-af-dark-border dark:bg-af-dark-surface">
            <span className="inline-flex items-center gap-1.5 rounded-full bg-af-light-success/15 px-3 py-1 text-xs font-semibold text-af-light-success dark:bg-af-dark-success/15 dark:text-af-dark-success">
              US-EAST-1 CONTROL PLANE
            </span>
            <h2 className="mt-4 font-display text-4xl font-extrabold tracking-tight">AgentForge OS</h2>
            <p className="mt-3 text-sm leading-relaxed text-af-light-muted dark:text-af-dark-muted">
              Autonomous Workforce & Multi-LLM Workflow Orchestrator Studio for regulated US enterprises.
            </p>
            <div className="mt-6 grid grid-cols-2 gap-4">
              <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
                <div className="text-xs text-af-light-muted dark:text-af-dark-muted">Active Pods</div>
                <div className="mt-1 font-display text-2xl font-bold">142</div>
              </div>
              <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
                <div className="text-xs text-af-light-muted dark:text-af-dark-muted">Monthly ROI</div>
                <div className="mt-1 font-display text-2xl font-bold text-af-light-success dark:text-af-dark-success">$148.2K</div>
              </div>
            </div>
          </div>
          <div className="col-span-6 flex items-center justify-center rounded-2xl border border-af-light-border bg-af-light-elevated p-10 dark:border-af-dark-border dark:bg-af-dark-elevated">
            <svg viewBox="0 0 280 280" className="h-72 w-72">
              <circle cx="140" cy="140" r="120" fill="none" stroke="currentColor" className="text-af-light-border dark:text-af-dark-border" strokeWidth="1.5" />
              <circle cx="140" cy="140" r="84" fill="none" stroke="currentColor" className="text-af-light-border dark:text-af-dark-border" strokeWidth="1.5" />
              <circle cx="140" cy="140" r="48" fill="none" stroke="currentColor" className="text-af-light-border dark:text-af-dark-border" strokeWidth="1.5" />
              <circle cx="140" cy="140" r="24" className="fill-af-light-primary dark:fill-af-dark-primary" />
              <text x="140" y="144" textAnchor="middle" className="fill-white font-display text-xs font-bold">142</text>
            </svg>
          </div>
        </div>
      );
    }

    if (id === 3) {
      return (
        <div className="grid grid-cols-12 gap-6">
          <div className="col-span-7 rounded-2xl border border-af-light-border bg-af-light-surface p-6 dark:border-af-dark-border dark:bg-af-dark-surface">
            <h2 className="font-display text-base font-bold">Multi-LLM Traffic Weighting</h2>
            <div className="mt-4 space-y-4">
              <div>
                <div className="flex justify-between text-xs font-semibold">
                  <span>GPT-5.2 Turbo (OpenAI US)</span>
                  <span className="font-mono text-af-light-primary dark:text-af-dark-primary">{sliderVal}%</span>
                </div>
                <input
                  type="range"
                  min={0}
                  max={100}
                  value={sliderVal}
                  onChange={(e) => setSliderVal(Number(e.target.value))}
                  className="mt-2 w-full accent-[#4F7DF3]"
                />
              </div>
              <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-3 text-xs dark:border-af-dark-border dark:bg-af-dark-elevated">
                Claude 4.5 Sonnet: {Math.max(0, 80 - sliderVal)}% • Gemini 2.5 Pro: 15% • Llama 4 70B: 5%
              </div>
            </div>
          </div>
          <div className="col-span-5 rounded-2xl border border-af-light-border bg-af-light-elevated p-6 dark:border-af-dark-border dark:bg-af-dark-elevated">
            <h3 className="font-display text-sm font-bold">Fallback Execution Chain</h3>
            <div className="mt-3 space-y-2.5 text-xs">
              {['1. GPT-5.2 Turbo (<300ms)', '2. Claude 4.5 Sonnet', '3. Gemini 2.5 Pro', '4. Llama 4 70B VPC'].map((s) => (
                <div key={s} className="rounded-lg border border-af-light-border bg-af-light-surface px-3 py-2.5 dark:border-af-dark-border dark:bg-af-dark-surface">
                  {s}
                </div>
              ))}
            </div>
          </div>
        </div>
      );
    }

    if (id === 5 || id === 13) {
      return (
        <div className="rounded-2xl border border-af-light-border bg-af-light-surface p-5 dark:border-af-dark-border dark:bg-af-dark-surface">
          <table className="w-full text-left text-xs">
            <thead className="border-b border-af-light-border text-af-light-muted dark:border-af-dark-border dark:text-af-dark-muted">
              <tr>
                <th className="py-2.5">Pod ID</th>
                <th>Workflow Name</th>
                <th>Department</th>
                <th>Model</th>
                <th>Tokens</th>
                <th>Cost (USD)</th>
                <th>SLA</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-af-light-border dark:divide-af-dark-border">
              {WORKFORCE_PODS.map((p) => (
                <tr key={p.code}>
                  <td className="py-3 font-mono font-bold text-af-light-primary dark:text-af-dark-primary">{p.code}</td>
                  <td className="font-semibold">{p.name}</td>
                  <td>{p.dept}</td>
                  <td>{p.model}</td>
                  <td className="font-mono">{p.tokens}</td>
                  <td className="font-mono">{p.cost}</td>
                  <td><span className="rounded-full bg-af-light-success/15 px-2 py-0.5 text-af-light-success dark:bg-af-dark-success/15 dark:text-af-dark-success">{p.sla}</span></td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      );
    }

    if (id === 11) {
      return (
        <div className="grid grid-cols-2 gap-4">
          {US_ENTERPRISES.map((org) => (
            <div key={org.name} className="rounded-2xl border border-af-light-border bg-af-light-surface p-5 dark:border-af-dark-border dark:bg-af-dark-surface">
              <div className="flex items-center justify-between">
                <h3 className="font-display text-base font-bold">{org.name}</h3>
                <span className="rounded-full bg-af-light-primary/15 px-2.5 py-0.5 text-[11px] font-semibold text-af-light-primary dark:bg-af-dark-primary/15 dark:text-af-dark-primary">
                  {org.tier}
                </span>
              </div>
              <p className="mt-1 text-xs text-af-light-muted dark:text-af-dark-muted">{org.city} • {org.region}</p>
              <div className="mt-3 font-mono text-xs text-af-light-success dark:text-af-dark-success">{org.pods} Pods • {org.spend}/mo</div>
            </div>
          ))}
        </div>
      );
    }

    if (id === 16) {
      const annual = Math.round(seats * 12 * 52 * 0.35 * 95);
      return (
        <div className="grid grid-cols-12 gap-6">
          <div className="col-span-5 rounded-2xl border border-af-light-success bg-af-light-elevated p-6 text-center dark:border-af-dark-success dark:bg-af-dark-elevated">
            <div className="text-xs font-bold uppercase text-af-light-muted dark:text-af-dark-muted">Projected Annual Savings</div>
            <div className="mt-2 font-display text-4xl font-extrabold text-af-light-success dark:text-af-dark-success">
              ${(annual / 1000).toFixed(1)}K USD
            </div>
            <div className="mt-2 text-xs">Payback Period: 19 Days</div>
          </div>
          <div className="col-span-7 rounded-2xl border border-af-light-border bg-af-light-surface p-6 dark:border-af-dark-border dark:bg-af-dark-surface">
            <div className="flex justify-between text-xs font-semibold">
              <span>Operator Seats</span>
              <span className="font-mono">{seats} Seats</span>
            </div>
            <input type="range" min={5} max={250} value={seats} onChange={(e) => setSeats(Number(e.target.value))} className="mt-3 w-full accent-[#10B981]" />
          </div>
        </div>
      );
    }

    if (id === 49) {
      return (
        <div className="mx-auto max-w-2xl rounded-2xl border-2 border-af-light-accent bg-af-light-elevated p-8 dark:border-af-dark-accent dark:bg-af-dark-elevated">
          <div className="flex items-center gap-3 text-af-light-accent dark:text-af-dark-accent">
            <AlertTriangle className="h-7 w-7" />
            <h2 className="font-display text-xl font-extrabold">EMERGENCY KILL-SWITCH INTERLOCK</h2>
          </div>
          <p className="mt-3 text-sm leading-relaxed">
            Activating the global interlock immediately halts 142 active workforce pods, drains 18 queued sessions, and revokes ephemeral execution tokens across us-east-1 and us-west-2.
          </p>
          <div className="mt-6 flex gap-3">
            <button className="rounded-xl bg-af-light-accent px-5 py-2.5 text-xs font-bold text-white dark:bg-af-dark-accent">
              CONFIRM GLOBAL PAUSE
            </button>
            <button className="rounded-xl border border-af-light-border px-5 py-2.5 text-xs font-semibold dark:border-af-dark-border">
              Cancel
            </button>
          </div>
        </div>
      );
    }

    return (
      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-8 rounded-2xl border border-af-light-border bg-af-light-surface p-6 dark:border-af-dark-border dark:bg-af-dark-surface">
          <div className="flex items-center justify-between">
            <div>
              <h2 className="font-display text-lg font-bold">{meta.title}</h2>
              <p className="text-xs text-af-light-muted dark:text-af-dark-muted">
                Archetype: {meta.archetype} • US-EAST-1 Production Control Plane
              </p>
            </div>
            <span className="rounded-full bg-af-light-primary/15 px-3 py-1 text-xs font-semibold text-af-light-primary dark:bg-af-dark-primary/15 dark:text-af-dark-primary">
              {meta.category}
            </span>
          </div>
          <div className="mt-6 grid grid-cols-3 gap-4">
            <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
              <div className="text-xs text-af-light-muted dark:text-af-dark-muted">Throughput</div>
              <div className="mt-1 font-display text-2xl font-bold">14.2K/m</div>
            </div>
            <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
              <div className="text-xs text-af-light-muted dark:text-af-dark-muted">P99 Latency</div>
              <div className="mt-1 font-display text-2xl font-bold">142 ms</div>
            </div>
            <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
              <div className="text-xs text-af-light-muted dark:text-af-dark-muted">US Cost / Run</div>
              <div className="mt-1 font-display text-2xl font-bold text-af-light-success dark:text-af-dark-success">$0.014</div>
            </div>
          </div>
        </div>
        <div className="col-span-4 rounded-2xl border border-af-light-border bg-af-light-elevated p-6 dark:border-af-dark-border dark:bg-af-dark-elevated">
          <div className="flex items-center gap-2 text-xs font-bold text-af-light-success dark:text-af-dark-success">
            <ShieldCheck className="h-4 w-4" /> SOC 2 TYPE II VERIFIED
          </div>
          <div className="mt-4 space-y-2.5 text-xs">
            {WORKFORCE_PODS.slice(0, 3).map((p) => (
              <div key={p.code} className="flex items-center justify-between rounded-lg border border-af-light-border bg-af-light-surface px-3 py-2 dark:border-af-dark-border dark:bg-af-dark-surface">
                <span className="font-medium">{p.name}</span>
                <span className="font-mono text-af-light-success dark:text-af-dark-success">{p.sla}</span>
              </div>
            ))}
          </div>
        </div>
      </div>
    );
  };

  return (
    <DesktopShell
      screenCode={meta.desktopCode}
      title={meta.title}
      category={meta.category}
      activeNav={id % 8}
      isDark={isDark}
      onToggleTheme={onToggleTheme}
    >
      {renderBody()}
    </DesktopShell>
  );
};
