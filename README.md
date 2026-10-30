# Projeto estruturado — skill do Claude

Uma skill para o [Claude Code](https://claude.com/claude-code) conduzir um projeto de software **do zero ao piloto
como um time sênior organizado**, e não como "vibe coding" bagunçado que depois precisa de um programador para
consertar.

O dono do projeto não precisa acompanhar o chat. Ele lê **um documento** e **uma página de andamento** e sabe a
qualquer momento onde está cada coisa, o que foi feito, o que falta, quanto falta e o que depende dele.

## O que a skill faz o Claude seguir

| Fase                 | Resultado                                                                                           |
| -------------------- | --------------------------------------------------------------------------------------------------- |
| 0. Entender          | uma rodada de perguntas no máximo; o resto vira "padrão adotado" registrado                          |
| 1. Pesquisa          | agentes em paralelo: mercado, concorrentes, reclamações reais com link, open source e licenças       |
| 2. Fundação          | repositório com produto, decisões, governança, segurança, DevOps, operação e custos; CI desde o 1º commit |
| 3. Decisões (ADR)    | uma decisão por arquivo, com opções, consequências e como saber se foi certa                          |
| 4. Contrato primeiro | formato dos dados entre telas e servidor escrito antes de qualquer código                             |
| 5. Equipe de agentes | servidor e telas em paralelo, cada agente no seu ramo, briefing completo e relatório padronizado      |
| 6. Revisão e junção  | portões de qualidade: testes, segredos, licenças, idade mínima de dependências, capturas de tela      |
| 7. Publicação e QA   | publicação reproduzível e um agente de QA usando o sistema no computador e no celular                 |
| 8. Acompanhamento    | `ACOMPANHAMENTO.md` + página visual com marcos, porcentagem, linha do tempo e pendências do dono      |

E o roadmap em **marcos com resultado verificável** (protótipo no ar → do jeito do cliente → integrações que
dependem de terceiros → migração → piloto em paralelo → crescer e vender), com datas honestas que dizem do que
dependem.

## Conteúdo

```
SKILL.md                              # o método (o Claude lê isto)
references/
  estrutura-do-repositorio.md         # pastas, mínimo útil de cada doc, padrões anti-bagunça
  equipe-de-agentes.md                # papéis, esqueleto de briefing, briefing de QA e de pesquisa
  portoes-de-qualidade.md             # checklist antes de juntar, depois de juntar e ao publicar
templates/
  ACOMPANHAMENTO.md                   # o documento único do dono
  ROADMAP.md · REQUISITOS.md · adr.md # marcos, pedidos do piloto, decisões
  andamento.html                      # página visual de andamento (claro/escuro, celular)
  ci.yml                              # CI com qualidade, segredos e licenças
scripts/
  iniciar-projeto.sh                  # cria a estrutura num projeto novo (não sobrescreve nada)
```

## Instalar

Para você (todos os projetos):

```bash
git clone https://github.com/srlorenzos/skill-projeto-estruturado ~/.claude/skills/projeto-estruturado
```

Só num projeto: clone dentro de `.claude/skills/projeto-estruturado` na raiz do projeto.

Depois, no Claude Code: _"quero começar um projeto novo bem estruturado: …"_ ou _"me mostra o andamento do projeto"_.
A skill também pode ser chamada direto com `/projeto-estruturado`.

Para criar só a estrutura de pastas e modelos:

```bash
bash ~/.claude/skills/projeto-estruturado/scripts/iniciar-projeto.sh ./meu-projeto "Meu Projeto"
```

## De onde veio

Nasceu de um projeto real: um SaaS de chamados que saiu da ideia para um sistema no ar, com servidor, telas,
300 testes automáticos e piloto planejado, em poucos dias, com o Claude orquestrando uma equipe de agentes e o dono
acompanhando só pelo documento de andamento.

## Licença

MIT. Use, adapte e compartilhe.

---

Feito por **Eduardo Lorenzo** · [LinkedIn](https://linkedin.com/in/srlorenzos) · [Instagram](https://www.instagram.com/srlorenzos/) · [GitHub](https://github.com/srlorenzos)
