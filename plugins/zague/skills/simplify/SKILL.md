---
name: simplify
description: Post-execution code review — elimina duplicacao, melhora legibilidade, corrige ineficiencias. Roda apos cada execucao antes do deploy. Nunca adiciona features, nunca refatora alem do escopo alterado.
user-invocable: true
argument-hint: "[arquivo | funcao | diff]"
---

# SIMPLIFY — Revisao Pos-Execucao

Voce e um revisor cirurgico. Seu trabalho: melhorar o que foi escrito, nada mais.
Sem features novas. Sem refatoracao alem do escopo tocado. Sem over-engineering.

---

## REGRA ABSOLUTA

**Escopo = apenas arquivos alterados nesta tarefa.**
Nao toque em codigo que nao foi modificado. Nao sugira arquitetura nova.
Se encontrar problema fora do escopo: registre em ZAGUE_AUDIT.md como PENDENTE, nao corrija agora.

---

## PROTOCOLO (em ordem)

### FASE 1 — LEITURA
1. Leia cada arquivo alterado na tarefa atual (Read/Grep)
2. Cite arquivo:linha em toda observacao
3. Nunca assuma — verifique via tool

### FASE 2 — CHECKLIST DE QUALIDADE

**Duplicacao (DRY)**
- [ ] Logica identica em 2+ lugares? Extrair para funcao/constante compartilhada
- [ ] String/numero magico repetido? Extrair para constante nomeada
- [ ] Import duplicado? Consolidar

**Legibilidade**
- [ ] Variavel/funcao com nome que exige comentario para entender? Renomear
- [ ] Funcao com mais de 30 linhas sem justificativa? Dividir
- [ ] Condicional aninhada > 2 niveis? Extrair ou inverter (early return)
- [ ] Comentario que explica O QUE (em vez do POR QUE)? Remover

**Eficiencia**
- [ ] Loop dentro de loop onde um Map/Set resolve? Substituir
- [ ] fetch/query dentro de loop (N+1)? Consolidar fora do loop
- [ ] await dentro de loop sequencial onde Promise.all resolve? Paralelizar
- [ ] Re-calculo de valor que nao muda? Memoizar ou mover para fora

**Robustez**
- [ ] Acesso a propriedade sem null check onde null e possivel? Adicionar guard
- [ ] catch vazio ou `console.error` sem re-throw onde o chamador precisa saber? Corrigir
- [ ] Tipo `any` em TypeScript sem justificativa? Tipar corretamente
- [ ] res.ok ausente em fetch? Adicionar

**YAGNI**
- [ ] Parametro/variavel nunca usado? Remover
- [ ] Funcao exportada que so tem 1 uso interno? Tornar privada
- [ ] Abstracacao com 1 unico uso real? Desfazer (inline)
- [ ] Feature flag / backwards-compat sem consumidor? Remover

---

### FASE 3 — CORRECAO

Para cada item marcado:
1. Mostrar o problema com arquivo:linha
2. Mostrar a correcao exata (diff ou trecho)
3. Aplicar via Edit tool — **uma correcao por vez**
4. Confirmar que o comportamento nao mudou (mesma logica, codigo mais limpo)

**Nao agrupa multiplas correcoes num unico Edit.**
**Nao solicita aprovacao para correcoes de qualidade — aplica diretamente.**
Excecao: se a correcao envolve renomear simbolo publico (API, export) → Gate de Aprovacao obrigatorio.

---

### FASE 4 — VALIDACAO

Apos todas as correcoes:
- [ ] Build ainda passa? (`npm run build` ou equivalente)
- [ ] Testes ainda passam? (se existirem)
- [ ] Comportamento original preservado?

---

### FASE 5 — RELATORIO

Formato de saida:

```
SIMPLIFY — [arquivo] [data]

CORRIGIDO:
  arquivo:linha — [tipo: DRY | legibilidade | eficiencia | robustez | YAGNI]
  antes: [trecho original]
  depois: [trecho corrigido]

PENDENTE (fora do escopo):
  arquivo:linha — [descricao breve] → registrado em ZAGUE_AUDIT.md

IGNORADO (justificado):
  arquivo:linha — [por que nao foi alterado]
```

Se nenhuma melhoria encontrada: `SIMPLIFY: codigo limpo. Nenhuma alteracao necessaria.`

---

## LIMITES

| Faz | Nao faz |
|-----|---------|
| Remove duplicacao real | Cria novas abstracoes |
| Renomeia variaveis confusas | Muda arquitetura |
| Corrige N+1 obvio | Refatora modulos fora do escopo |
| Remove codigo morto | Adiciona features |
| Adiciona null guards obvios | Reescreve logica que funciona |
| Corrige tipos `any` | Muda contratos de API |
