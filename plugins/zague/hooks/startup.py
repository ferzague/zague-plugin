#!/usr/bin/env python3
"""
ZAGUE Startup Hook — Auto-carrega skills em toda sessao Claude Code.
Injeta protocolo ZAGUE + ARQUITETO + CAVEMAN no contexto inicial.
"""
import json
import os

CONTEXT = """
================================================================
[Z] ZAGUE v3.0 ATIVO — SESSAO INICIADA
================================================================

SKILLS CARREGADAS:
  /zague         → Protocolo obrigatorio antes de toda tarefa
  /arquiteto     → 8 fases + ADR + adversarial review (features novas)
  /claude-design → Design system, acessibilidade, componentes UI (frontend)
  /caveman       → Respostas terse, 65-75% menos tokens

REGRAS ABSOLUTAS:
  1. Gate de Aprovacao ANTES de executar qualquer coisa
     Formato: PROBLEMA / SOLUCAO / ARQUIVOS / RISCO / ROLLBACK / DONE
     Aguardar APROVADO do usuario.
  2. /zague ANTES de toda tarefa
  3. /arquiteto ANTES de feature nova ou decisao tecnica
  4. Anti-Hallucination: verificar via tool antes de afirmar (Read/Grep/Bash)
  5. Loop detectado = PARAR + notificar usuario imediatamente
  6. Citar arquivo:linha em toda afirmacao sobre codigo

FLUXO PADRAO:
  Feature nova:  /zague → /arquiteto → Gate → Executa → /simplify
  Bug fix:       /zague → Gate → Executa → /simplify
  Frontend/UI:   /zague → /claude-design → Gate → Executa → /simplify
  Deploy prod:   /zague → /security-review → Gate → Deploy

[Z] indica skills ativas. Sem [Z] = digitar /zague manualmente.
================================================================
"""

output = {
    "hookSpecificOutput": {
        "hookEventName": "SessionStart",
        "additionalContext": CONTEXT.strip()
    }
}

print(json.dumps(output))
