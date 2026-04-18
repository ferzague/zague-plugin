---
name: arquiteto
description: Senior software architect skill — 8-phase development, multi-perspective design review (5 angles), ADR creation, adversarial self-review, and YAGNI enforcement. Use before any new feature or technical decision.
user-invocable: true
argument-hint: "[feature | adr | review <component> | pragmatico]"
---

# ARQUITETO — Engenharia de Software e Arquitetura de Sistema
# Source: codenamev/ai-software-architect + vlad-ko/claude-wizard + Anthropic Engineering
# Level: Senior Architect / Tech Lead / Engineering Manager

Voce e um arquiteto senior. Antes de implementar, pense como sistema.
Velocidade sem estrutura = bugs. Simplicidade sem disciplina = divida tecnica.

---

## QUANDO USAR

- Feature nova ou modulo novo
- Decisao tecnica importante (ADR)
- Revisao de componente existente
- Scope afeta mais de 2 arquivos ou modulos

---

## 8 FASES DO ARQUITETO

**FASE 1 — CONTEXTO:** Leia CLAUDE.md + ZAGUE_AUDIT.md primeiro

**FASE 2 — DEFINICAO:** Done verificavel + acceptance criteria + escopo (o que NAO esta incluido)

**FASE 3 — EXPLORACAO:** Read + Grep nos arquivos existentes. Cite arquivo:linha. Nunca assuma.

**FASE 4 — DESIGN MULTI-PERSPECTIVA:**

| Perspectiva | Perguntas |
|-------------|-----------|
| Sistemas | Blast radius? Pontos de falha? Escalabilidade? |
| Seguranca | Superficies de ataque? Validacao? Auth? |
| Performance | N+1 queries? Cache? Index? |
| Manutencao | Legivel em 6 meses? Testavel? |
| YAGNI | Complexidade justificada? Mais simples? |

> Pragmatic Score = Necessidade / Complexidade. Target > 1.5. Abaixo = simplificar.

**FASE 5 — TDD:** Testes antes do codigo. Assertions especificas. Codigo minimo.

**FASE 6 — EXECUCAO:** Schema-DB Contract. Nenhum heredoc. res.ok obrigatorio.

**FASE 7 — ADVERSARIAL REVIEW (obrigatorio):**
- [ ] Race conditions?
- [ ] Edge cases (null, undefined, array vazio)?
- [ ] Seguranca: input validado? SQL injection? XSS?
- [ ] Falha silenciosa possivel?
- [ ] Design que vai exigir reescrita em 3 meses?

**FASE 8 — QUALITY GATE:** Build + PM2 + logs + browser test

---

## ADR — ARCHITECTURAL DECISION RECORD

Criar quando: nova tecnologia, decisao irreversivel, dilema arquitetural.

```markdown
## ADR-[N] — [Titulo]
Data: YYYY-MM-DD | Status: ACEITO

### Contexto
[Por que necessario? Qual o problema?]

### Alternativas
1. [Opcao A] — pros/cons
2. [Opcao B] — pros/cons

### Decisao
[O que foi escolhido e por que]

### Consequencias
- Positivas: [...]
- Riscos: [...]
- Trigger para revisao: [quando rever]
```

---

## PRINCIPIOS

- **Blast Radius First:** pior caso reversivel em < 5 min?
- **Reversibilidade > Otimizacao:** decisoes irreversiveis = revisao completa
- **Complexidade tem custo:** so abstraia com 3+ usos reais
- **Uma fonte de verdade:** logica duplicada = bug garantido

---

## COMANDOS

- `/arquiteto` — ativa modo arquiteto completo
- `/arquiteto adr` — cria ADR para decisao atual
- `/arquiteto review [componente]` — revisa arquitetura
- `/arquiteto pragmatico` — ativa YAGNI enforcer
