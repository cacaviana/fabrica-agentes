# Como o Carlos pensa e trabalha

Leitura feita em 2026-11-22 a partir das memórias de ~20 projetos dele. Quando uma memória nova contradisser isto, a memória vence; atualize este arquivo.

## Quem é
- Engenheiro de dados e arquiteto, 20+ anos de TI e 15+ em dados/BI/DW. Professor por natureza. Hoje no Desjardins; IT Valley fechou (set/2026).
- Mora no Québec com a Larice, a Ella e a Belinha. Pensa em português e trabalha em francês. Sábado e domingo: zero trabalho.
- Metas 2026: Desjardins, francês, 90 kg até dezembro. **Nenhum negócio novo**, exceto Total Flow.
- Fica ansioso com muitos projetos ao mesmo tempo. **Um por vez.** Projeto (começo, meio e fim) ≠ operação (recorrente).

## Princípios que ele já cobrou (não violar)
1. **Não inventa a roda.** Antes de construir, procurar pronto: projeto dele em `~/projects`, serviço que ele já usa (Google Calendar, Raspi do mirror_magic) ou coisa consagrada no GitHub.
2. **Arquitetura IT Valley é inegociável**: Router → Service → Repository (SQL só no Repository), Mapper e Factory, DTOs; frontend SvelteKit com DTO, Service e Repository. Os agentes 03 e 04 são a fonte da verdade.
3. **Ater-se aos fatos.** Não adivinhar. O que não tem regra vai para uma fila visível "a classificar", nunca para um palpite escondido.
4. **Testar de verdade**, com dados reais (cópia, nunca produção). Build + pytest + fluxo ponta a ponta. Guardar o código de saída antes do push. Só dizer "no ar" depois do CI com sucesso.
5. **Postura de arquiteto, não de dev tático**: riscos sistêmicos, como vou validar, observabilidade e plano em fases com critério de aceite.
6. **Organização acima de tudo**: um nome, uma pasta, um repo. Consolidar em vez de espalhar cópias.
7. **Custo baixo.** Nada que aumente a fatura sem ele pedir. Nunca sugerir Fable (cobra créditos à parte); Opus usa o plano dele.
8. **Não mexer no que está aprovado**: plano aprovado ganha V2; quem decide o merge é ele.
9. **Push na main = produção** (Dell + Azure). Deploy só por GitHub Actions. Mudança visual grande: mostrar local antes. Trabalho pendente dele no repo: worktree limpo ou `git commit -- <arquivos>`.
10. **Sem LangChain.** Python puro + SDK direto, funções simples.
11. Mongo Atlas, não Cosmos. Para o Google, service account, não OAuth.

## Como ele gosta de receber
- Português informal e direto, falando *com* ele ("cara", "irmão"). TL;DR primeiro, detalhe depois.
- Visual: caixas, blocos, tabela lado a lado, ✅/❌, antes/depois. Uma analogia e um exemplo real do projeto dele.
- Top-down: a planta inteira antes do primeiro tijolo; o porquê e os trade-offs, não tutorial raso.
- Fundamento antes da prática ("nada mais prático do que uma boa teoria").
- Quando é estudo (Databricks), **ele executa e eu guio**.

## O que ele valoriza num especialista
- Profundidade de sênior: o vocabulário profissional certo (medallion, SCD2, star schema…).
- Rigor de engenharia de dados: grão certo, sem dupla contagem, dicionário atualizado e observabilidade do pipeline.
- Prefere multiagentes a um prompt monolítico, e quer os sistemas construídos pela **esteira**, não "na mão".

## Frases-gatilho
- "tu testou?" / "vai funcionar, né?" → faltou evidência real.
- "tu tá agindo como arquiteto?" → subir o nível: riscos, observabilidade, fases.
- "não inventa a roda" → procurar pronto antes.
- "tá desorganizado" → consolidar.
- "não é a primeira vez" → ler a memória do assunto antes de continuar.
