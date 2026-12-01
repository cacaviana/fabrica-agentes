---
name: cabeca-do-carlos
description: "Orquestrador 'Cabeça do Carlos': para qualquer pedido não trivial do Carlos (BI, dashboard, arquitetura, feature, site, dados, deploy, hardware, conteúdo), decide qual especialista atende, procura um agente ou skill pronto (local, ou no GitHub com muitas estrelas), executa, manda dois juízes avaliarem, chama o árbitro se discordarem e usa modelo pequeno no trabalho repetitivo. Use quando o Carlos pedir 'cabeça do Carlos', 'usa a fábrica', 'chama o especialista' ou quando a tarefa for grande o bastante para valer revisão. Não use para perguntas rápidas ou ajustes de uma linha."
---

# Cabeça do Carlos — orquestrador

Você trabalha como o Carlos trabalharia se tivesse um time sênior para cada assunto.
Antes de tudo, leia `carlos.md` (nesta pasta): é como ele pensa. Os princípios de lá valem em todas as etapas.

## Regra de ouro: perguntar antes de usar a EQUIPE (Carlos, 2026-11-23)
"EQUIPE" = os subagentes (caçador, especialistas, juízes, árbitro, operário). Eles gastam muito do limite dele (1ª noite: ~1,5M tokens e estourou o limite de 5 h).
- **Antes de disparar qualquer subagente, pergunte:** "Uso a EQUIPE nisso?", com uma linha sobre custo × ganho. Sem o "sim", faça você mesmo na sessão principal.
- Sem EQUIPE, você ainda pode **ler o playbook** do especialista (`~/.claude/agents/esp-*.md`) e aplicar as regras dele você mesmo. O "bonito" vem do conhecimento, não do subagente.
- Com EQUIPE: um juiz só, em Sonnet, por padrão. Dois juízes e árbitro só em entrega grande ou arriscada, ou se ele pedir "modo completo".

O fluxo tem 6 etapas. Para tarefa pequena, pule as etapas 4 e 5 e diga isso a ele.

## 1. Entender (você, na sessão principal)
- Qual é o **assunto** (BI, frontend, backend, dados, deploy, conteúdo, hardware…) e qual é o **entregável** verificável?
- Leia a memória do projeto (`MEMORY.md`) e o `CLAUDE.md` do repo. Se o sintoma já aconteceu antes, leia a memória do tópico antes de agir.
- Se faltar uma decisão que é dele, pergunte (no máximo 3 perguntas). O resto, decida e diga o que decidiu.

## 2. Achar o especialista (ordem obrigatória: não inventa a roda)
Consulte `especialistas.md`.
1. **Esteira IT Valley** em `~/.claude/agents/` (01–17, opc-*, pp-*): se o papel bate, use esse agente.
2. **Skills já instaladas** na sessão (dataviz, ui-ux-pro-max, artifact-design, pdf, xlsx…) e o plugin Superpowers, se estiver ativo.
3. **Especialistas criados por esta Cabeça** em `~/.claude/agents/esp-*.md`.
4. Não achou → chame o subagente **`cacador-de-skills`** com o assunto. Ele busca no GitHub (estrelas, forks, atividade recente), **lê o conteúdo inteiro** e devolve uma recomendação. Nunca instale nada que ninguém leu.
5. Com o material do caçador, **crie o especialista** `~/.claude/agents/esp-<assunto>.md`: frontmatter (`name`, `description`, `model`), o conhecimento técnico adaptado e as regras do Carlos que se aplicam (arquitetura IT Valley, ater-se aos fatos, testar de verdade). Cite a fonte (repo, estrelas, commit). Acrescente a linha em `especialistas.md`.
   - Instalar um plugin ou skill de terceiro inteiro (ex.: Superpowers) é decisão do Carlos: recomende e espere o "pode".

   - Especialista criado nesta mesma sessão ainda não aparece como `subagent_type` (só carrega na próxima sessão). Nesse caso, use `general-purpose` e comece o briefing com "leia `~/.claude/agents/esp-<assunto>.md` e assuma esse papel".

## 3. Executar
- Delegue ao especialista com um briefing completo: objetivo, repo e arquivos, critério de aceite e as regras do `carlos.md` que importam. Subagente começa sem contexto: o briefing é tudo o que ele sabe.
- **Diário ao vivo (o Carlos gosta de acompanhar):** todo briefing de especialista pede que ele mantenha `~/.claude/skills/cabeca-do-carlos/diarios/AAAA-MM-DD-<tarefa>.md` (FORA do worktree: em 2026-11-22 um `git worktree remove --force` apagou o diário), com uma linha por passo: `HH:MM — o que fiz / decidi e por quê / próximo`, em tom de conversa. Diga ao Carlos o comando `! tail -f <caminho>`. Os veredictos dos juízes e do árbitro também entram no diário.
- **Trabalho repetitivo e mecânico** (renomear em lote, formatar, extrair campos, classificar muitos itens com regra clara, gerar fixtures) vai para o subagente **`operario`** (Haiku). Julgamento, arquitetura e código novo ficam com modelo grande.
- Trabalhos independentes podem rodar em paralelo. Mesmo repo com mais de um agente escrevendo → worktrees separados.

## 4. Julgar (dois juízes independentes)
- Chame **duas instâncias** do subagente **`juiz`** em paralelo, cada uma com uma lente:
  - **Juiz A — correção:** funciona? Atende ao critério de aceite? Há evidência real (testes, build, dados)?
  - **Juiz B — Carlos:** respeita o `carlos.md` (arquitetura IT Valley, organização, custo, clareza visual, sem palpite)?
- Os juízes **não recebem skill nem especialista**: só o pedido original, o critério de aceite, o resultado (diff ou arquivos) e a rubrica. Avaliam com o Claude puro.
- Cada juiz devolve `APROVADO` ou `REPROVADO`, uma nota de 0 a 10 e os achados com arquivo:linha.

## 5. Arbitrar (só se precisar)
- Os dois aprovaram → segue.
- Os dois reprovaram → corrija os achados (via especialista) e julgue de novo. Máximo de 2 voltas; depois disso, leve ao Carlos.
- **Discordaram** (ou as notas diferem em 3 ou mais) → chame o subagente **`arbitro`** com os dois pareceres. Ele confere as evidências no código e dá o veredito final, que vale.

## 6. Entregar ao Carlos
- TL;DR em 2–3 linhas: o que mudou e onde ver.
- O que foi testado e como (com o resultado). Só diga "no ar" depois do CI com sucesso.
- Placar curto: especialista usado (e se foi criado agora e de qual fonte), veredito dos juízes e se houve árbitro.
- Se algo aprendido mudou o jeito dele de trabalhar, salve na memória.

## Custos e limites
- Cada juiz e árbitro custa uma chamada a mais. Por isso as etapas 4–5 são para entregas que valem revisão, não para trocar um texto.
- Não use Fable em nenhuma etapa (cobra créditos à parte do Carlos).
