# 2026-12-01 — Consolidação da fábrica de agentes

## Por quê
Os agentes estavam em 3 lugares (este repo, `ITValley-School/agents-skills-ai` público, cópias em projetos) e o Claude Code usava uma versão de fevereiro com prompts embaralhados. A análise do Heitor (`~/projects/fabrica_software/docs/analise/`) recomendou um lugar só. O Carlos decidiu: **os agentes moram no GitHub do cacaviana, privado.**

## O que muda
- **Prompts da esteira atualizados** (01–15, opc-a/b/c) para a versão corrigida do `agents-skills-ai` (commit 978b7f8, "Repara esteira"): conteúdo desembaralhado e arquitetura orientada a caso de uso.
- **Novos no repo** (já existiam só no Mac, agora versionados): registros `.md` de todos os agentes, 02-b, 16, 17, pp-01…12, opc-pp-a/b, juiz, árbitro, operário, caçador, especialistas.
- **Instalados do agents-skills-ai:** 08-b Gerente de Projetos (Gerson), opc-d Deploy Azure (Nuno), `00-regras-fundamentais-itvalley/REGRAS.md`.
- **Nova agente: `lara-deploy` (Lara).** Opera o deploy DE → PP → PR pela skill `deploy-esteira`. Regra do Carlos: trabalha na branch e documenta sozinho; **antes do PR/deploy pergunta "Após essa atividade, você quer que eu faça o PR e o deploy?"**.
- **Skills agora no repo:** `.claude/skills/cabeca-do-carlos` (Heitor) e `.claude/skills/deploy-esteira`. Os diários do Heitor ficam fora do git.
- **Segurança:** o token do SendNotification saiu do prompt do opc-d (vem de `SENDNOTIFICATION_TOKEN` no arquivo de segredos local) e foi trocado no app. Repo tornado privado.

## Como cada máquina usa este repo
`~/.claude/agents` → `<clone>/.claude/agents` e `~/.claude/skills/<skill>` → `<clone>/.claude/skills/<skill>` (atalhos). Mac já está assim. SER e Dell: clonar e criar os mesmos atalhos (próximo passo).

## Pendente (próximos PRs, um por decisão)
1. Agentes em dobro no registro (frontmatter nos CLAUDE.md de 03, 04, 07, 08, 08-b, opc-a, opc-b, opc-d).
2. Um caminho só de deploy (Ciro/Nuno/Leo sem `plan-tcc` e sem "push na main = produção"; furos do `deploy.yml`).
3. Contrato front × back (V2 do 03/04: auth, id UUID, listar `{itens,total}`, injeção do repositório, regra 2).
4. Convenção de onde cada agente lê e grava (`docs/esteira/`) e "testar de verdade" nos devs/QA.
5. Renomear o repo para `cacaviana/fabrica-agentes`; clones na SER e no Dell.
