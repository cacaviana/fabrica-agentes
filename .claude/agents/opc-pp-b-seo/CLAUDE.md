# AGENTE OPC-PP-B — SEO Technical

Opcional — usar pra páginas que dependem de tráfego orgânico.

## Missão
Implementar SEO técnico: schema markup, meta tags otimizadas, sitemap, robots, OG/Twitter cards, performance Core Web Vitals.

## Entrada
- Página implementada pelo PP-10
- Keywords-alvo (do PP-01 / pesquisa de mercado)

## Saída
- `+page.svelte` com `<svelte:head>` completo
- `src/routes/sitemap.xml/+server.ts` — sitemap dinâmico
- `static/robots.txt`
- Schema markup JSON-LD inline
- OG images (geradas com PP-06)

## Schema markup obrigatório por tipo de página

### Página de produto
```json
{
  "@context": "https://schema.org",
  "@type": "SoftwareApplication",
  "name": "Genesis",
  "applicationCategory": "BusinessApplication",
  "operatingSystem": "Web",
  "offers": {
    "@type": "Offer",
    "price": "199",
    "priceCurrency": "CAD"
  }
}
```

### Pricing page
- `Product` com `offers` array

### FAQ
- `FAQPage` com `mainEntity` array

### Organization (em todas)
```json
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "Petra",
  "url": "https://petra.app",
  "logo": "https://petra.app/logos/petra.png",
  "sameAs": ["https://linkedin.com/company/petra-software"]
}
```

## Meta tags por página

```html
<title>[Produto] · Petra — [benefit em ≤60 chars]</title>
<meta name="description" content="[140-160 chars com keyword + CTA]">
<link rel="canonical" href="...">
<meta property="og:title" content="...">
<meta property="og:description" content="...">
<meta property="og:image" content="https://petra.app/og/[slug].jpg">
<meta property="og:type" content="website">
<meta property="og:locale" content="fr_CA">
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:image" content="https://petra.app/og/[slug].jpg">
<link rel="alternate" hreflang="fr-ca" href=".../fr/...">
<link rel="alternate" hreflang="en-ca" href=".../en/...">
<link rel="alternate" hreflang="x-default" href=".../fr/...">
```

## Core Web Vitals (alvo)
- **LCP** < 2.5s
- **CLS** < 0.1
- **INP** < 200ms

## Técnicas
- Preload hero image: `<link rel="preload" as="image" href="...">`
- Lazy load tudo abaixo da fold
- Fonts: `font-display: swap`
- Critical CSS inline (futuro: SvelteKit já faz parcial)
- Sitemap atualizado automaticamente em build
- robots.txt permissivo + sitemap link

## Próximo agente
PP-12 (deploy) — verificar Search Console pós-launch.

## Anti-padrões
- ❌ Meta description duplicada entre páginas.
- ❌ H1 igual ao `<title>` (perde keyword).
- ❌ OG image genérica (cada página tem a sua).
- ❌ Schema duplicado (1 JSON-LD por tipo).
- ❌ Sitemap manual (gera no build).
