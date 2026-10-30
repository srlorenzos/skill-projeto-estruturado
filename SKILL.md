---
name: projeto-estruturado
description: Conduz um projeto de software do zero ao piloto como um time sênior organizado, com o Claude orquestrando agentes. Pesquisa antes de codar, monorepo com documentação de produto, decisões registradas (ADR), governança, segurança e custos, contrato da API antes das telas, equipe de agentes em ramos separados, portões de qualidade, publicação com teste no navegador, um único documento de acompanhamento para o dono e uma página visual de andamento com marcos, porcentagem e linha do tempo. Use quando o usuário quiser começar um projeto novo "bem feito", "organizado", "como uma empresa grande faria", "sem vibe coding bagunçado"; pedir roadmap, marcos, piloto, acompanhamento ou andamento de um projeto; ou quando um projeto já existente precisar ganhar essa estrutura.
---

# Projeto estruturado

O dono do projeto não quer acompanhar o chat nem decidir detalhes técnicos. Ele quer **saber onde está cada coisa,
o que foi feito, o que falta e quanto falta**, e quer um produto que não precise de um programador depois para
consertar o que a IA fez. Esta skill é o método para isso.

Princípios que valem em todas as fases:

1. **Pesquisar antes de construir.** Mercado, concorrentes, reclamações reais e licenças open source.
2. **Decidir por escrito.** Toda escolha relevante vira uma linha no acompanhamento e, se técnica, um ADR.
3. **Contrato primeiro.** O formato dos dados entre telas e servidor é escrito antes de qualquer tela ou servidor.
4. **Um documento para o dono.** `ACOMPANHAMENTO.md`: situação, decisões, diário, perguntas que não travam.
5. **O dono não decide pelo chat.** Perguntas que não bloqueiam vão para o acompanhamento com um **padrão adotado**;
   o trabalho segue. Só pergunte no chat o que realmente trava.
6. **Linguagem do dono.** Explique em português simples, sem jargão. Diga "atendente" para pessoa e "agente de IA"
   para IA; nunca deixe a palavra ambígua.
7. **Nada entra sem passar pelos portões** (testes, revisão, segredos, licenças, dependências recentes).
8. **Publicado não é pronto**: depois de publicar, um agente de QA usa o sistema no navegador, no computador e no
   celular, antes de anunciar.

## Fases

### Fase 0 — Entender (uma rodada de perguntas, no máximo)

Descubra só o que muda a arquitetura: quem usa, primeiro cliente/piloto, o que já usam hoje e o que odeiam nisso,
canais/integrações obrigatórias, onde vai rodar, se será vendido. Se o usuário não souber, **adote um padrão,
registre e siga**. Defina a **meta do Marco 1** em uma frase ("um sistema no ar em que se pode X, Y e Z").

### Fase 1 — Pesquisa (agentes em paralelo)

Dispare pesquisas independentes em paralelo (ver `references/equipe-de-agentes.md`, modelo "Pesquisador"):
mercado local, líderes globais, alternativas open source e suas licenças, concorrentes diretos, reclamações reais de
usuários (com citação e link). Cada uma vira um arquivo em `docs/pesquisa/`. Feche com
`docs/produto/VISAO-DO-PRODUTO.md`: posicionamento, princípios, módulos, escopo do Marco 1, o que fica de fora.

### Fase 2 — Fundação do repositório

Crie a estrutura com `scripts/iniciar-projeto.sh` (ou à mão, seguindo `references/estrutura-do-repositorio.md`):

- `README.md` didático (o que é, para quem, diagrama, mapa do repositório) e `ACOMPANHAMENTO.md` no topo.
- `docs/produto` (visão, roadmap, glossário, requisitos do piloto), `docs/arquitetura/adr`, `docs/governanca`
  (papéis, fluxo de trabalho, definição de pronto, padrões de código, licenças), `docs/seguranca`, `docs/devops`,
  `docs/itil` (só o que se usa: incidentes, mudanças, backup, runbooks), `docs/finops` (custos atuais e por cliente).
- CI desde o primeiro commit: formatação, lint, tipos, testes, varredura de segredos, auditoria de licenças
  (`templates/ci.yml`).
- Repositório **privado** por padrão. Segredos só fora do Git (arquivo local fora do repositório ou no servidor).

Esses documentos existem para **o time ser organizado**, não para o dono decidir. Mantenha-os curtos e verdadeiros;
documento que ninguém lê é dívida.

### Fase 3 — Decisões (ADR)

Uma decisão por arquivo, com contexto, opções, decisão, consequências e "como saberemos se foi certo"
(`templates/adr.md`). Numere em sequência e indexe em `docs/arquitetura/README.md`. Decisões do dono também viram
linha na tabela de decisões do acompanhamento, com data e quem decidiu.

### Fase 4 — Contrato primeiro

Escreva o pacote de contrato (ex.: esquemas Zod + mapa de rotas, ou OpenAPI) com a lista oficial de rotas, entradas,
saídas e códigos de erro. Servidor e telas importam dele; nenhuma rota existe fora do mapa. Mudanças posteriores só
**acrescentam**; quebras exigem nova versão. Os agentes **não alteram o contrato**: anotam propostas no relatório e o
orquestrador decide.

### Fase 5 — Equipe de agentes

O orquestrador (modelo mais forte) planeja, escreve o contrato, revisa e junta. Os agentes (modelo mais barato)
constroem, cada um **num ramo/worktree próprio**, em paralelo, com briefing completo
(`references/equipe-de-agentes.md`): o que ler antes, entregas numeradas, limites (o que não tocar), ambiente
(portas próprias, sem recursos pesados na máquina do dono), comandos que precisam ficar verdes e o formato do
relatório final (entregue, como rodar, resultados, desvios, propostas de contrato, ramo e hash).

Diretrizes novas do dono durante o trabalho: mande para o agente em execução em vez de esperar ele terminar.

### Fase 6 — Revisão e junção

Para cada ramo entregue, aplique `references/portoes-de-qualidade.md`: rode tudo de novo, confira dependências
novas (licença e **idade mínima de versão**; nunca aceite exceção para pacote publicado nos últimos dias), olhe as
capturas de tela, leia os desvios do relatório, junte no principal e rode tudo outra vez. Conflitos em lockfile:
regenere, nunca edite à mão.

### Fase 7 — Publicação e QA

Publique por script reproduzível (constrói no servidor, gera segredos no servidor na primeira vez, migra, sobe).
Teste o caminho principal em produção você mesmo (login, ler, escrever, proteções). Depois dispare o agente de QA
(modelo em `references/equipe-de-agentes.md`) em largura de computador e de celular, temas claro e escuro, com
relatório por gravidade (P1–P4) e nota por área. Corrija, publique, repita até não haver P1/P2.

### Fase 8 — Acompanhamento contínuo

A cada marco ou decisão:

- Atualize `ACOMPANHAMENTO.md` (`templates/ACOMPANHAMENTO.md`): data/hora, tabela de etapas com ✅ 🔄 ⏳,
  porcentagem honesta do marco atual e até o piloto, onde ver (links e como entrar, sem expor senha), decisões,
  diário, perguntas com padrão adotado.
- Atualize a **página visual de andamento** (`templates/andamento.html`, publicada como página/artifact): tarja
  amarela no topo com o que o dono precisa fazer (com o marco em que cada coisa será necessária), dois medidores
  (marco atual e até o piloto), "já feito" e "falta", linha do tempo por marcos com estado e dependências externas,
  pedidos novos marcados como NOVO.
- Commite e envie. Atualize a memória do projeto, se houver.

## Marcos e piloto

Organize o roadmap em **marcos com resultado verificável**, não em tarefas (`templates/ROADMAP.md`):

| Marco | Ideia                                                                                       |
| ----- | ------------------------------------------------------------------------------------------- |
| 0     | Base: servidor, pesquisa, organização, contrato                                              |
| 1     | Protótipo no ar: o fluxo principal funcionando de ponta a ponta, publicado e testado        |
| 2     | Do jeito do primeiro cliente: o que ele usa todo dia, sem depender de terceiros              |
| 3     | Integrações que dependem de autorização externa (separadas, porque a data não é sua)         |
| 4     | Migração do sistema antigo + recursos de valor (IA, relatórios)                              |
| 5     | Piloto em paralelo com o sistema antigo, ajustes semanais, dia da virada                     |
| 6+    | Crescer e vender                                                                             |

Regras para datas e porcentagens:

- Datas são **estimativas** e dizem do que dependem (cota de uso da IA, acesso de terceiros). Marco que depende de
  terceiros é medido em "dias após a autorização", não em data fixa.
- Porcentagem é honesta e pode **cair** quando o escopo cresce; explique por quê.
- Cada pedido novo do dono entra em `docs/produto/REQUISITOS-<CLIENTE>.md` (`templates/REQUISITOS.md`) com a solução
  adotada e o marco, e aparece na página de andamento.
- Quando algo pedido não é possível como o dono imagina (limite técnico real), diga com franqueza e ofereça a
  alternativa mais próxima.

## Comunicação com o dono

- Comece pela resposta. Depois: o que foi feito, onde ver, o que vem a seguir.
- Pedidos ao dono: passo a passo numerado, com link direto, botão exato e o que digitar.
- Nunca afirme algo que não verificou. Resultado de teste com número; falha com o motivo.
- Valores em moeda local; idioma do dono em tudo, inclusive mensagens entre passos.
