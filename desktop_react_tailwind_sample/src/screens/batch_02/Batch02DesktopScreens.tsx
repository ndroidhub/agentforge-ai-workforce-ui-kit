import React from 'react';
import { Rocket, ShieldCheck } from 'lucide-react';
import { DesktopShell } from '../../components/DesktopShell';
import { BATCH_02_SCREENS } from '../../data/agentforgeData';

interface ScreenProps {
  id: number;
  isDark: boolean;
  onToggleTheme: () => void;
}

export const Batch02DesktopScreen: React.FC<ScreenProps> = ({ id, isDark, onToggleTheme }) => {
  const meta = BATCH_02_SCREENS[id - 51] ?? BATCH_02_SCREENS[0];

  const renderBody = () => {
    if (id === 61) {
      return (
        <div className="grid grid-cols-12 gap-6">
          <div className="col-span-5 flex items-center justify-center rounded-2xl border border-af-light-border bg-af-light-surface p-8 dark:border-af-dark-border dark:bg-af-dark-surface">
            <svg viewBox="0 0 220 220" className="h-56 w-56">
              <polygon points="110,18 190,64 190,156 110,202 30,156 30,64" fill="none" stroke="currentColor" className="text-af-light-border dark:text-af-dark-border" strokeWidth="1.5" />
              <polygon points="110,32 176,72 184,148 110,186 42,148 44,72" className="fill-af-light-primary/25 stroke-af-light-primary dark:fill-af-dark-primary/25 dark:stroke-af-dark-primary" strokeWidth="2" />
            </svg>
          </div>
          <div className="col-span-7 rounded-2xl border border-af-light-border bg-af-light-elevated p-6 dark:border-af-dark-border dark:bg-af-dark-elevated">
            <h2 className="font-display text-base font-bold">6-Axis Capability Benchmark</h2>
            <div className="mt-4 space-y-3 text-xs">
              {[['Reasoning Depth', '92%'], ['Code Synthesis', '85%'], ['SOC 2 Compliance', '96%'], ['FinOps Accuracy', '88%']].map(([k, v]) => (
                <div key={k} className="flex justify-between rounded-lg border border-af-light-border bg-af-light-surface px-3 py-2 dark:border-af-dark-border dark:bg-af-dark-surface">
                  <span>{k}</span>
                  <span className="font-mono font-bold text-af-light-primary dark:text-af-dark-primary">{v}</span>
                </div>
              ))}
            </div>
          </div>
        </div>
      );
    }

    if (id === 100) {
      return (
        <div className="rounded-2xl border-2 border-af-light-success bg-af-light-elevated p-8 dark:border-af-dark-success dark:bg-af-dark-elevated">
          <div className="inline-flex items-center gap-2 rounded-full bg-af-light-success/15 px-3 py-1 text-xs font-bold text-af-light-success dark:bg-af-dark-success/15 dark:text-af-dark-success">
            <ShieldCheck className="h-4 w-4" /> BATCH 02 • 100% CERTIFIED
          </div>
          <h2 className="mt-4 font-display text-2xl font-extrabold">50 Autonomous Personas Ready for Production</h2>
          <p className="mt-2 text-sm text-af-light-muted dark:text-af-dark-muted">
            All US compliance gates (SOC 2 Type II, HIPAA BAA, CCPA, NYDFS), FIDO2 hardware keys, and fallback LLM routes verified.
          </p>
          <button className="mt-6 inline-flex items-center gap-2 rounded-xl bg-af-light-primary px-5 py-2.5 text-xs font-bold text-white dark:bg-af-dark-primary">
            <Rocket className="h-4 w-4" /> Deploy Batch 02 Workforce
          </button>
        </div>
      );
    }

    return (
      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-8 rounded-2xl border border-af-light-border bg-af-light-surface p-6 dark:border-af-dark-border dark:bg-af-dark-surface">
          <h2 className="font-display text-lg font-bold">{meta.title}</h2>
          <p className="mt-1 text-xs text-af-light-muted dark:text-af-dark-muted">
            Archetype: {meta.archetype} • US-EAST-1 Persona Studio
          </p>
          <div className="mt-6 grid grid-cols-2 gap-4">
            <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
              <div className="text-xs text-af-light-muted dark:text-af-dark-muted">Alignment Score</div>
              <div className="mt-1 font-display text-2xl font-bold text-af-light-success dark:text-af-dark-success">98.4%</div>
            </div>
            <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
              <div className="text-xs text-af-light-muted dark:text-af-dark-muted">Unit Cost / Run</div>
              <div className="mt-1 font-display text-2xl font-bold">$0.018</div>
            </div>
          </div>
        </div>
        <div className="col-span-4 rounded-2xl border border-af-light-border bg-af-light-elevated p-6 dark:border-af-dark-border dark:bg-af-dark-elevated">
          <div className="text-xs font-bold text-af-light-success dark:text-af-dark-success">US COMPLIANCE BOUND</div>
          <div className="mt-3 text-xs text-af-light-muted dark:text-af-dark-muted">
            SOC 2 Type II • HIPAA BAA • CCPA/CPRA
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
      activeNav={2}
      isDark={isDark}
      onToggleTheme={onToggleTheme}
    >
      {renderBody()}
    </DesktopShell>
  );
};
