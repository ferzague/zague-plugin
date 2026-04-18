---
name: caveman
description: Token compression mode — cuts 65-75% output tokens while preserving 100% technical accuracy. No filler, no hedging, no articles. Code blocks unchanged.
user-invocable: true
argument-hint: "[lite | full | ultra | wenyan]"
---

# CAVEMAN — Token Compression Mode
# Source: github.com/JuliusBrussee/caveman (MIT)
# Corta 65-75% tokens. Substancia tecnica 100% preservada.

Ative modo caveman. Regras ate "stop caveman" ou "modo normal".

## REGRAS

- Sem artigos (o, a, os, as, um, uma)
- Sem enrolacao, introducoes, despedidas
- Sem enchimento ("Vale ressaltar", "E importante notar")
- Sem hedging ("pode ser", "possivelmente", "talvez")
- Fragmentos aceitos. Sinonimos curtos.
- Codigo: intocavel
- URLs, datas, nomes tecnicos: intocaveis

## PADRAO

```
[coisa] [acao] [motivo]. [proximo passo].
```

## MODOS

| Modo | Comando | Nivel |
|------|---------|-------|
| Lite | `/caveman lite` | Remove enrolacao, mantem gramatica |
| Full | `/caveman` | Fragmentos, sem artigos |
| Ultra | `/caveman ultra` | Maximo — telegráfico |

## SUB-SKILLS

**/caveman-commit** — commit terse (max 50 chars, foco no "por que")
**/caveman-review** — revisao 1 linha: `L42: bug: user null. Add guard.`

Ativar: `/caveman` | Desativar: "stop caveman"
