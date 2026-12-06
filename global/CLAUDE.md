# CLAUDE.md

Repositorio com agentes IT Valley em pastas individuais.

## Estrutura
- `agents/<agente>/CLAUDE.md`: prompt completo por agente

## Ordem da esteira (core)
- `01-prd-analyst`
- `02-analista-de-tela`
- `03-arquiteto-it-valley-backend`
- `04-arquiteto-it-valley-frontend`
- `05-arquiteto-designer`
- `06-dev-mockado`
- `07-arquiteto-sql-plus-mongodb`
- `08-p-o-product-owner`
- `09-dev-frontend`
- `10-dev-backend`
- `11-qa-unitario`
- `12-qa-integracao`
- `13-qa-tela`
- `14-playwright-e2e`
- `15-guardiao-de-arquitetura`

## Opcionais
- `opc-a-ui-ux-opcional`
- `opc-b-mensageria-opcional`
- `opc-c-engenheiro-de-dados-plus-bi-opcional`

## Deploy (OBRIGATÓRIO — NÃO usar zip deploy)
- **Método**: GitHub Actions (CI/CD via `.github/workflows`)
- **NUNCA** fazer deploy via zip, pacote local ou `az webapp deploy --src-path`
- **Servidor Azure**: `plan-tcc` (App Service Plan)
- **Resource Group**: `rg-webapp`
- **Configurações obrigatórias no App Service**:
  - SCM Basic Auth Publishing: `true`
  - Basic Authentication: `true`
- **Fluxo correto**:
  1. Criar/atualizar workflow em `.github/workflows/`
  2. Usar `actions/checkout` + build + `azure/webapps-deploy` (ou deploy via SCM/Kudu)
  3. Publish profile ou OIDC como credencial (salvar no GitHub Secrets)
  4. Push para o branch trigger → GitHub Actions faz o deploy automaticamente
- **NUNCA gerar arquivo zip para deploy manual**

## Projetos pessoais do Carlos (lembrar em qualquer pasta)
- **Agente de rede social / editorial / conteúdo** = projeto `~/projects/editorial-carlos` (GitHub privado `cacaviana/editorial-carlos`).
  - **Missão:** « Démocratiser l'IA pour le Québec »; **inimigo comum:** le hype et la panique.
  - **Agentes:**
    - `.claude/agents/pauta-carlos.md`: notícia → ganchos + roteiro YouTube com projeto + 3 Reels;
    - `.claude/agents/ganchos-carlos.md`: ganchos.
  - **Fonte de verdade:** `editorial/formato-do-programa.md`.
  - **Roteiros:** `editorial/roteiros/`.
  - **Site local:** `cd editorial/site && python3 -m http.server 8643`.
  - Se o Carlos perguntar "lembra do agente de rede social / de ganchos / de pauta / do programa", é isso: abrir/ler esse repo.
- **FlowQuote** (SaaS de soumissions) = `~/projects/FlowQuote`. Memória completa na pasta de memória desse projeto.

## Dois devs: Mac e Dell (decisão do Carlos, 2026-12-06)
- **Mac** = computador de trabalho do Carlos. **Dell** (linharesviana-server) = segundo dev, falando com o Carlos pelo Claude Voice (celular).
- Os dois têm os MESMOS agentes, skills e regras (este repositório `fabrica-agentes`; o Dell puxa a cada 15 min).
- **O ponto de encontro é o git/GitHub.** Ninguém controla o outro.
  - Dell trabalha em branch `dell/<tema>` e faz push DESSA branch (nunca na main, nunca `--force`). Na mensagem do commit: o que fez, o que falta, como testar.
  - Mac lê o que o Dell fez (`dell-status`, `dell-status branches`) e incorpora (revisa, testa, faz merge/PR como sempre).
- PR na main e deploy continuam com a regra de sempre: perguntar ao Carlos antes.
