---
name: deploy-esteira
description: "Processo de deploy do Carlos (estilo Desjardins, todo no GitHub): PR da branch na main → CI; merge → DE; tag vX.Y.Z → PP; publicar a Release → PR (produção). Use quando o Carlos (ou um agente) pedir 'faz o deploy', 'sobe pro DE/PP/PR', 'cria a release', 'promove', 'rollback', ou para preparar um repositório novo com o pipeline DE/PP/PR. Não use para deploy por zip manual (proibido)."
---

# Deploy pela esteira (DE → PP → PR)

Todo sistema tem **3 ambientes** e **uma produção só**. O processo é sempre o mesmo; o que muda por sistema é **onde** cada ambiente roda, e isso fica em `deploy/ambientes.yml` do repositório.

| Evento no GitHub | O que o pipeline faz | Quem decide |
|---|---|---|
| PR aberto/atualizado para `main` | **CI**: `make check` (lint, tipos, testes, camadas) | automático |
| Merge na `main` | **build uma vez** (artefato com o SHA) + deploy **DE** | automático |
| Tag `vX.Y.Z` | promove **o mesmo artefato** para **PP** | **o Carlos aprova** a versão |
| Release `vX.Y.Z` publicada | promove **o mesmo artefato** para **PR** (produção) | **o Carlos (ou o Eder) publica** = aprovação registrada |
| Botão "Run workflow" | re-executa ou faz rollback para uma tag escolhida | manual |

Onde as máquinas entram (regra fixa):
- **SER** = fábrica + DE + PP local. **Nunca produção.**
- **Dell** = produção dos sistemas internos (Noos, Petra Coach, claude-voz).
- **Azure** = produção dos sistemas com alunos ou clientes (TaskDemand, FlowQuote) + PP no plano grátis F1.

## Regra do Carlos: trabalhar sozinho, publicar só com o ok dele (2026-12-01)
- Branch, commits, `make check` e documentação (descrição do PR, issue, versão sugerida) podem ser feitos sem perguntar.
- **Antes de abrir o PR, parar e perguntar:** "Após essa atividade, você quer que eu faça o PR e o deploy?" Mostrar a branch, os commits, os arquivos alterados e o destino.
- Sem "sim", nada de PR, merge, tag ou Release. O "sim" vale só para essa mudança. PP e produção pedem ok de novo (passos 5 e 6).
- Quem executa este processo é a agente **Lara** (`~/.claude/agents/lara-deploy.md`).

## Regras que nunca quebram
- **Um deploy por vez no mesmo servidor** (cinco builds juntos travaram o B1 da Petra). Destino só o de `deploy/ambientes.yml`, conferido com `az appservice plan list`.
- **Nunca** deploy por zip manual, `az webapp deploy --src-path` ou cópia de arquivo. Só pelo pipeline.
- **Nunca** pular o CI. Se o `make check` falha, o deploy não acontece.
- **Build uma vez só.** PP e PR recebem o artefato construído no merge (mesmo SHA). Nunca rebuild para produção.
- **Sempre pedir o ok do Carlos** antes de criar a tag (PP) e antes de publicar a Release (PR). Mostre o que vai entrar.
- **No máximo 2 tentativas.** Falhou duas vezes, pare e mostre o erro ao Carlos.
- **Logs curtos:** `gh run view --log-failed | tail -40`. Nunca despejar o log inteiro.
- Só dizer "está no ar" depois do pipeline verde **e** do health check respondendo.

## O processo (siga na ordem)

### 1. Conferir antes
```bash
git status --short                   # tem que estar limpo (ou só o que vai no PR)
git branch --show-current            # nunca trabalhar direto na main
make check                           # tem que passar localmente
test -f deploy/ambientes.yml         # o repo tem que estar preparado (senão, ver "Preparar um repositório")
```
Procure segredos no diff (`git diff main... | grep -iE "key|secret|password|token"`) e arquivos `.zip`. Achou, pare.

### 2. Abrir o PR para a main
```bash
git push -u origin HEAD
gh pr create --base main --fill --body "$(cat <<'EOF'
## O que muda
- ...

Closes #N
EOF
)"
```
Commits no padrão Conventional Commits (`feat:`, `fix:`, `refactor:`…): é deles que sai o número da versão.

### 3. Esperar o CI
```bash
gh pr checks --watch
```
Vermelho → `gh run view <id> --log-failed | tail -40`, corrigir, push. Duas falhas seguidas → parar e chamar o Carlos.

### 4. Merge → DE
```bash
gh pr merge --squash --delete-branch
gh run watch $(gh run list --branch main --workflow deploy.yml -L 1 --json databaseId -q '.[0].databaseId')
```
Depois confira o health do DE (a URL está em `deploy/ambientes.yml`): `curl -fsS <url-DE>/api/health`.

### 5. Tag → PP (pedir ok)
```bash
~/.claude/skills/deploy-esteira/scripts/proxima-versao.sh   # sugere vX.Y.Z pelos commits desde a última tag
```
Mostre ao Carlos: a versão sugerida e a lista `git log --oneline <ultima-tag>..main`. Com o ok:
```bash
git switch main && git pull
git tag -a vX.Y.Z -m "vX.Y.Z" && git push origin vX.Y.Z
gh run watch $(gh run list --workflow deploy.yml -L 1 --json databaseId -q '.[0].databaseId')
curl -fsS <url-PP>/api/health
```

### 6. Release → PR (produção, pedir ok)
Mostre as notas que vão sair (`gh release create vX.Y.Z --generate-notes --draft` e depois `gh release view vX.Y.Z`). Com o ok do Carlos:
```bash
gh release edit vX.Y.Z --draft=false        # publicar = aprovar a produção
gh run watch $(gh run list --workflow deploy.yml -L 1 --json databaseId -q '.[0].databaseId')
curl -fsS <url-PR>/api/health
```

### 7. Atualizar o Project (rastreabilidade)
Para cada issue que entrou na versão (`Closes #N` nos PRs da release):
```bash
~/.claude/skills/deploy-esteira/scripts/marcar-ambiente.sh <numero-do-project> <owner/repo> <issue> PR vX.Y.Z
```
Isso põe o campo **Ambiente = Produção** no Project e comenta "🚀 vX.Y.Z em produção" na issue.

### 8. Rollback (se der errado)
Nunca corrigir em produção na mão. Volte para a Release anterior, que reaproveita o artefato dela:
```bash
gh workflow run deploy.yml -f ambiente=PR -f versao=vX.Y.(Z-1)
```
Depois abra uma issue 🟥 Bug com o que aconteceu.

## Preparar um repositório novo
1. Copie `templates/deploy.yml` para `.github/workflows/deploy.yml` e `templates/ambientes.yml` para `deploy/ambientes.yml`. Preencha os destinos.
2. Crie os environments `DE`, `PP` e `PR` no repositório (Settings → Environments) e coloque os segredos de cada um lá (ex.: `AZURE_PUBLISH_PROFILE`).
3. Garanta um `Makefile` com `check` e `build`.
4. Faça um PR pequeno e rode o processo inteiro uma vez (DE → PP → PR) antes de considerar pronto.

## Onde ver tudo no GitHub
- **Pipelines:** aba **Actions** (cada workflow = um "pipeline"; o run mostra o desenho Build → DE → PP → PR).
- **O que está em cada ambiente:** página **Deployments** do repositório.
- **Commits por dev:** aba Code → 🕐 "N Commits" → filtro "All users"; total em Insights → Contributors.
- **O que entrou numa versão:** a página da Release.
- **Itens andando até a produção:** o Project do sistema (campo Ambiente).
