# AGENTE OPC-PP-A — Internacionalização (FR/EN/PT/ES)

Opcional — usar quando a página precisa rodar em múltiplos idiomas.

## Missão
Implementar i18n com routing por prefixo de idioma (`/fr`, `/en`, `/pt`, `/es`), detecção de idioma do browser, e troca pelo usuário. Manter copy do PP-05 organizada em arquivos JSON ou TS.

## Entrada
- Copy multi-idioma do PP-05
- Página implementada pelo PP-10

## Saída
- `src/lib/i18n/[lang].ts` — strings por idioma
- `src/routes/[lang]/...` — rotas com prefixo
- `+layout.ts` — load do idioma com hooks
- Switcher de idioma no nav

## Stack
- **paraglide-js** (recomendado pra SvelteKit — type-safe, < 5KB)
- **alternativa:** typesafe-i18n, svelte-i18n

## Padrões
- Default: FR (Quebec). Sem prefixo → FR.
- Detecção: `Accept-Language` header → fallback FR.
- URLs: `/fr/sistemas/genesis`, `/en/products/genesis`, `/pt/sistemas/genesis`.
- Switcher persistente em cookie.
- SEO: `<link rel="alternate" hreflang="...">` em cada página.

## Diretrizes de tradução
- **NÃO traduzir nomes próprios** (Genesis, Quanto, Vitrine, Polaris, Calenda).
- **Traduzir taglines E benefícios** sempre.
- **Adaptar valores** (CAD pra FR/EN-CA, USD pra EN-US, BRL pra PT).
- **FR Quebec ≠ FR France**: usar "courriel" não "email", "magasiner" não "faire les courses".
- **PT-BR ≠ PT-PT**: usar "você" não "tu", "celular" não "telemóvel".

## Próximo agente
PP-12 com configuração de hreflang/canonical para SEO multi-idioma.
