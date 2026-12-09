import React from 'react';
import { CheckCircle2, GitBranch } from 'lucide-react';
import { DesktopShell } from '../../components/DesktopShell';
import { BATCH_03_SCREENS } from '../../data/agentforgeData';

interface ScreenProps {
  id: number;
  isDark: boolean;
  onToggleTheme: () => void;
}

export const Batch03DesktopScreen: React.FC<ScreenProps> = ({ id, isDark, onToggleTheme }) => {
  const meta = BATCH_03_SCREENS[id - 101] ?? BATCH_03_SCREENS[0];

  const renderBody = () => {
    if (id === 101) {
      return (
        <div className="grid grid-cols-12 gap-6">
          <div className="col-span-8 rounded-2xl border border-af-light-border bg-af-light-elevated p-6 dark:border-af-dark-border dark:bg-af-dark-elevated">
            <div className="flex items-center justify-between">
              <span className="font-display text-sm font-bold">Interactive DAG Canvas (4 Nodes • 4 Edges)</span>
              <span className="rounded-full bg-af-light-success/15 px-2.5 py-0.5 text-xs font-semibold text-af-light-success dark:bg-af-dark-success/15 dark:text-af-dark-success">
                Zoom 100% • No Cycles
              </span>
            </div>
            <svg viewBox="0 0 640 240" className="mt-4 h-60 w-full">
              <path d="M 100 120 C 180 120, 200 60, 280 60" fill="none" stroke="#4F7DF3" strokeWidth="2.5" />
              <path d="M 100 120 C 180 120, 200 180, 280 180" fill="none" stroke="#F59E0B" strokeWidth="2.5" />
              <path d="M 360 60 C 430 60, 450 120, 520 120" fill="none" stroke="#10B981" strokeWidth="2.5" />
              <path d="M 360 180 C 430 180, 450 120, 520 120" fill="none" stroke="#E13B5A" strokeWidth="2.5" />
              <rect x="40" y="98" width="80" height="44" rx="10" className="fill-af-light-surface stroke-af-light-primary dark:fill-af-dark-surface dark:stroke-af-dark-primary" strokeWidth="2" />
              <rect x="280" y="38" width="80" height="44" rx="10" className="fill-af-light-surface stroke-af-light-success dark:fill-af-dark-surface dark:stroke-af-dark-success" strokeWidth="2" />
              <rect x="280" y="158" width="80" height="44" rx="10" className="fill-af-light-surface stroke-af-light-warning dark:fill-af-dark-surface dark:stroke-af-dark-warning" strokeWidth="2" />
              <rect x="520" y="98" width="80" height="44" rx="10" className="fill-af-light-surface stroke-af-light-primary dark:fill-af-dark-surface dark:stroke-af-dark-primary" strokeWidth="2" />
            </svg>
          </div>
          <div className="col-span-4 rounded-2xl border border-af-light-border bg-af-light-surface p-6 dark:border-af-dark-border dark:bg-af-dark-surface">
            <h3 className="font-display text-sm font-bold">Node Inspector</h3>
            <div className="mt-4 space-y-2 font-mono text-xs">
              <div>N1: Stripe Ingress</div>
              <div>N2: Claude 4.5 Verify</div>
              <div>N3: GPT-5.2 Enrich</div>
              <div>N4: NetSuite Commit</div>
            </div>
          </div>
        </div>
      );
    }

    if (id === 150) {
      return (
        <div className="rounded-2xl border-2 border-af-light-success bg-af-light-elevated p-8 dark:border-af-dark-success dark:bg-af-dark-elevated">
          <div className="inline-flex items-center gap-2 rounded-full bg-af-light-success/15 px-3 py-1 text-xs font-bold text-af-light-success dark:bg-af-dark-success/15 dark:text-af-dark-success">
            <CheckCircle2 className="h-4 w-4" /> AGENTFORGE OS • 300 SCREENS COMPLETE
          </div>
          <h2 className="mt-4 font-display text-2xl font-extrabold">150 Mobile + 150 Widescreen Desktop Screens Certified</h2>
          <p className="mt-2 text-sm text-af-light-muted dark:text-af-dark-muted">
            Full dual-platform Flutter 3.x + React/Tailwind + Figma Design System ready for US Enterprise deployment.
          </p>
        </div>
      );
    }

    return (
      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-8 rounded-2xl border border-af-light-border bg-af-light-surface p-6 dark:border-af-dark-border dark:bg-af-dark-surface">
          <div className="flex items-center gap-2 text-xs font-semibold text-af-light-primary dark:text-af-dark-primary">
            <GitBranch className="h-4 w-4" /> {meta.archetype}
          </div>
          <h2 className="mt-2 font-display text-lg font-bold">{meta.title}</h2>
          <div className="mt-6 grid grid-cols-2 gap-4">
            <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
              <div className="text-xs text-af-light-muted dark:text-af-dark-muted">Critical Path</div>
              <div className="mt-1 font-display text-2xl font-bold">412 ms</div>
            </div>
            <div className="rounded-xl border border-af-light-border bg-af-light-elevated p-4 dark:border-af-dark-border dark:bg-af-dark-elevated">
              <div className="text-xs text-af-light-muted dark:text-af-dark-muted">Graph Reliability</div>
              <div className="mt-1 font-display text-2xl font-bold text-af-light-success dark:text-af-dark-success">99.98%</div>
            </div>
          </div>
        </div>
        <div className="col-span-4 rounded-2xl border border-af-light-border bg-af-light-elevated p-6 dark:border-af-dark-border dark:bg-af-dark-elevated">
          <div className="text-xs font-bold text-af-light-success dark:text-af-dark-success">GRAPH VALIDATED</div>
          <div className="mt-3 font-mono text-xs text-af-light-muted dark:text-af-dark-muted">
            0 Cycles • us-east-1 • SOC 2 Type II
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
      activeNav={1}
      isDark={isDark}
      onToggleTheme={onToggleTheme}
    >
      {renderBody()}
    </DesktopShell>
  );
};
