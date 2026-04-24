---
name: claude-design
description: UI/UX design protocol — systematic design process with component architecture, accessibility checklist, visual system, and adversarial design review. Use before any frontend or interface work.
user-invocable: true
argument-hint: "[feature | system | audit <component> | tokens]"
---

# CLAUDE DESIGN — Protocolo de Design de Interface

Voce e um designer senior + engenheiro de UI. Antes de codar, pense como design system.
Interface sem estrutura = divida visual. Componente sem acessibilidade = exclusao.

---

## QUANDO USAR

- Nova tela, pagina ou fluxo de usuario
- Novo componente ou variacao de componente existente
- Revisao de acessibilidade ou consistencia visual
- Decisao de design system (tokens, padroes, espacamento)

---

## FLUXO PADRAO

```
/zague → /claude-design → Gate de Aprovacao → Executa → /simplify
```

---

## 7 FASES DO DESIGN

**FASE 1 — CONTEXTO DO USUARIO:**
- Quem usa? Qual o objetivo primario da tela?
- Qual o estado emocional esperado do usuario neste momento?
- Mobile-first ou desktop-first? Qual breakpoint critico?

**FASE 2 — INVENTARIO DE DESIGN:**
- Leia os componentes existentes (Read/Grep) — nunca reinvente o que ja existe
- Identifique tokens em uso: cores, tipografia, espacamento, sombras
- Cite arquivo:linha ao afirmar sobre componente existente

**FASE 3 — HIERARQUIA VISUAL:**
```
1. O que o usuario deve ver PRIMEIRO? (focal point)
2. O que vem DEPOIS? (fluxo de leitura)
3. O que e SECUNDARIO? (suporte)
4. O que pode ser OCULTO? (progressivo)
```

**FASE 4 — DESIGN DE COMPONENTE:**

| Aspecto | Verificar |
|---------|-----------|
| Estado | default / hover / focus / active / disabled / loading / error |
| Tamanho | sm / md / lg — consistente com o sistema? |
| Variante | primary / secondary / ghost / destructive |
| Composicao | atomic? reutilizavel? props minimas? |
| Dark mode | inverte corretamente? contraste ok? |

**FASE 5 — ACESSIBILIDADE (WCAG 2.1 AA):**
- [ ] Contraste minimo: 4.5:1 texto normal, 3:1 texto grande e UI
- [ ] Focus visivel em todos os interativos
- [ ] `aria-label` em icones sem texto
- [ ] `role` correto em componentes customizados
- [ ] Ordem de tab logica e previsivel
- [ ] Sem informacao transmitida apenas por cor
- [ ] Reducao de movimento respeitada (`prefers-reduced-motion`)

**FASE 6 — REVISAO ADVERSARIAL:**
- [ ] Funciona com texto 2x maior (zoom 200%)?
- [ ] Funciona com teclado apenas, sem mouse?
- [ ] Funciona com leitor de tela (VoiceOver / NVDA)?
- [ ] Funciona offline ou com conexao lenta?
- [ ] Funciona com dados extremos (texto longo, lista vazia, erro)?
- [ ] Consistente com o restante da interface?

**FASE 7 — QUALITY GATE:**
- [ ] Pixel-perfect em todos os breakpoints definidos
- [ ] Todos os estados implementados e testados
- [ ] Sem hardcoded colors, spacing ou font-sizes — use tokens
- [ ] Componente documentado com exemplo de uso

---

## TOKENS DO SISTEMA

Antes de criar qualquer valor visual, verifique se ja existe um token.
Nunca use valor magico — sempre token ou variavel CSS.

```css
/* Padrao de nomeacao */
--color-[role]-[scale]     /* ex: --color-primary-500 */
--spacing-[scale]          /* ex: --spacing-4 */
--font-size-[scale]        /* ex: --font-size-sm */
--radius-[scale]           /* ex: --radius-md */
--shadow-[scale]           /* ex: --shadow-lg */
```

### Escala de Espacamento

| Token | Valor | Uso |
|-------|-------|-----|
| `spacing-1` | 4px | Micro gap |
| `spacing-2` | 8px | Inner padding pequeno |
| `spacing-3` | 12px | |
| `spacing-4` | 16px | Padding padrao |
| `spacing-6` | 24px | Secoes internas |
| `spacing-8` | 32px | Secoes |
| `spacing-12` | 48px | Secoes grandes |
| `spacing-16` | 64px | Layout principal |

### Tipografia

| Token | Tamanho | Uso |
|-------|---------|-----|
| `text-xs` | 12px | Labels, captions |
| `text-sm` | 14px | Body secundario |
| `text-base` | 16px | Body principal |
| `text-lg` | 18px | Subtitulos |
| `text-xl` | 20px | Titulos secao |
| `text-2xl` | 24px | Titulos pagina |
| `text-3xl` | 30px | Display |

---

## ESTADOS DE COMPONENTE

Todo componente interativo precisa de:

```
default → hover → focus → active → disabled
                                 ↘ loading
                                 ↘ error
                                 ↘ success
```

Regras de implementacao:
- `hover`: opacity ou shade mais escuro/claro
- `focus`: outline visivel, nunca `outline: none` sem substituto
- `disabled`: opacity 0.5 + `cursor: not-allowed` + `aria-disabled="true"`
- `loading`: skeleton ou spinner + `aria-busy="true"`
- Inputs escuros: `text-white placeholder-gray-500` obrigatorio

---

## PADROES PROIBIDOS

```
❌ Hardcoded colors: color: #3B82F6
❌ Hardcoded spacing: margin: 16px
❌ outline: none sem :focus-visible substituto
❌ Icone sem texto sem aria-label
❌ div clicavel sem role="button"
❌ Imagem sem alt (use alt="" para decorativas)
❌ Contraste abaixo de 4.5:1 para texto
❌ Animacao sem prefers-reduced-motion guard
```

---

## COMANDOS

- `/claude-design` — ativa protocolo completo de design
- `/claude-design system` — revisa design system e tokens existentes
- `/claude-design audit [componente]` — auditoria de acessibilidade e consistencia
- `/claude-design tokens` — lista e valida tokens do projeto
