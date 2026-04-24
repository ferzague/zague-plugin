# ZAGUE Plugin — Sistema de Inteligencia Critica Diamante v3.0

> Engineering excellence protocol for zero-defect software delivery.
> Built for teams that can't afford to repeat mistakes.

---

## Install (1 command)

**Claude Code Marketplace:**
```bash
claude plugin marketplace add ferzague/zague-plugin
claude plugin install zague@zague-marketplace
```

**macOS / Linux / WSL:**
```bash
bash <(curl -s https://raw.githubusercontent.com/ferzague/zague-plugin/main/plugins/zague/hooks/install.sh)
```

**Windows PowerShell:**
```powershell
irm https://raw.githubusercontent.com/ferzague/zague-plugin/main/plugins/zague/hooks/install.ps1 | iex
```

---

## What you get

| Skill | Command | Purpose |
|-------|---------|---------|
| **ZAGUE** | `/zague` | Engineering protocol — approval gate, anti-loop, 5-Why, deploy checklist |
| **ARQUITETO** | `/arquiteto` | 8-phase architecture — ADR, multi-perspective review, adversarial self-review |
| **CLAUDE DESIGN** | `/claude-design` | UI/UX design protocol — design system, tokens, accessibility (WCAG 2.1 AA), component states, adversarial design review |
| **CAVEMAN** | `/caveman` | 65-75% token compression — terse responses, full technical accuracy |

**Auto-loads on every session** — `[Z]` badge confirms skills are active.

---

## The Problem This Solves

Without ZAGUE:
- AI executes without approval → unintended changes
- Same bug fixed twice → lost productivity
- No architecture review → technical debt accumulates
- Verbose responses → token waste

With ZAGUE:
- **Gate de Aprovacao** blocks execution until you say APROVADO
- **AUDIT log** prevents repeating work
- **8-phase ARQUITETO** catches design flaws before coding
- **CLAUDE DESIGN** enforces accessibility, tokens, and component consistency
- **CAVEMAN** cuts response tokens by 65-75%

---

## How It Works

```
Open Claude Code
      ↓
[Z] appears in status bar (skills loaded)
      ↓
/zague → reads AUDIT, defines Done criteria, anti-loop check
      ↓
/arquiteto → 8-phase design + ADR (for new features)
      ↓
Gate: PROBLEMA / SOLUCAO / ARQUIVOS / RISCO / ROLLBACK / DONE
      ↓
Await APROVADO
      ↓
Execute → /simplify → Deploy → Update AUDIT
```

---

## Workflow by Task Type

| Task | Skills |
|------|--------|
| New feature | `/zague` → `/arquiteto` → Gate → Execute → `/simplify` |
| Bug fix | `/zague` → Gate → Execute → `/simplify` |
| Frontend/UI | `/zague` → `/claude-design` → Gate → Execute → `/simplify` |
| Production deploy | `/zague` → `/security-review` → Gate → Deploy |
| Long session | `/caveman` active from start |

---

## Skills Detail

### /zague — Engineering Protocol
- **Approval Gate**: template PROBLEMA/SOLUCAO/ARQUIVOS/RISCO/ROLLBACK/DONE required before any action
- **Anti-Loop**: reads ZAGUE_AUDIT.md, stops if task already done
- **5-Why Analysis**: root cause, not symptoms
- **Schema-DB Contract**: SQL + Prisma schema + generate (all 3 together)
- **Deploy Checklist**: build + PM2 + logs + functional test

### /arquiteto — Architecture Engineering
- **8 Development Phases**: Context → Definition → Exploration → Design → TDD → Execute → Adversarial Review → Quality Gate
- **Multi-Perspective Design**: Systems / Security / Performance / Maintainability / YAGNI
- **ADR Templates**: Architectural Decision Records for important decisions
- **Adversarial Self-Review**: attack your own code before declaring done
- **Pragmatic Enforcer**: Pragmatic Score = Necessity/Complexity, target > 1.5

### /claude-design — UI/UX Design Protocol
- **7 Design Phases**: User Context → Inventory → Visual Hierarchy → Component Design → Accessibility → Adversarial Review → Quality Gate
- **Design Tokens**: naming conventions, spacing scale, typography scale — no magic values ever
- **WCAG 2.1 AA Checklist**: contrast, focus, aria, keyboard, reduced-motion
- **Component States**: default / hover / focus / active / disabled / loading / error — all mandatory
- **Adversarial Review**: zoom 200%, keyboard-only, screen reader, slow connection, edge data
- **Commands**: `/claude-design system` · `/claude-design audit <component>` · `/claude-design tokens`

### /caveman — Token Compression
- **Modes**: lite / full (default) / ultra
- **Rules**: no articles, no filler, no hedging, fragments OK
- **Code untouched**: technical content 100% preserved
- **Sub-skills**: `/caveman-commit`, `/caveman-review`

---

## Sources

- ZAGUE Protocol: original engineering system built for YesConnect/YesFinance
- ARQUITETO: synthesizes [codenamev/ai-software-architect](https://github.com/codenamev/ai-software-architect) + [vlad-ko/claude-wizard](https://github.com/vlad-ko/claude-wizard) + Anthropic Engineering principles
- CAVEMAN: based on [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) (MIT)

---

## License

MIT — Use freely, improve openly.
