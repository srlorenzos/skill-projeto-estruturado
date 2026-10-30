# Estrutura do repositório

Ponto de partida para um produto web com servidor e telas (monorepo). Adapte os nomes à stack; mantenha a ideia:
**produto, decisões e operação documentados ao lado do código, e o acompanhamento no topo**.

```
.
├── README.md                  # o que é, para quem, diagramas, mapa do repositório
├── ACOMPANHAMENTO.md          # ÚNICO documento que o dono precisa ler
├── CHANGELOG.md · SECURITY.md · CONTRIBUTING.md · LICENSE · NOTICE
├── .github/
│   ├── workflows/ci.yml       # formato, lint, tipos, testes, segredos, licenças
│   ├── CODEOWNERS · pull_request_template.md · dependabot.yml
│   └── ISSUE_TEMPLATE/        # funcionalidade, defeito (P1–P4), mudança (RFC)
├── apps/                      # o que roda: api, web, worker, portal…
├── packages/
│   ├── contracts/             # contrato da API: a espinha (Fase 4)
│   ├── domain/                # regras de negócio puras, sem I/O, cobertura alta
│   ├── sdk/                   # cliente da API + lógica sem DOM (reuso no app de celular)
│   ├── ui/                    # design system: tokens, componentes, movimento
│   └── config/                # lint e tsconfig compartilhados, regra de fronteira
├── infra/                     # compose, scripts de publicação, ambiente de dev
└── docs/
    ├── produto/               # VISAO-DO-PRODUTO, ROADMAP, GLOSSARIO, REQUISITOS-<CLIENTE>
    ├── arquitetura/           # README (camadas + índice) e adr/0000-modelo.md, 0001-…
    ├── governanca/            # PAPEIS-E-RACI, FLUXO-DE-TRABALHO, DEFINICAO-DE-PRONTO,
    │                          # PADROES-DE-CODIGO, DECISOES-ADR, LICENCAS-E-PROPRIEDADE
    ├── seguranca/             # política, LGPD/privacidade, modelo de ameaças, incidentes
    ├── devops/                # AMBIENTES, CI-CD, INFRAESTRUTURA, OBSERVABILIDADE, BANCO-DE-DADOS
    ├── itil/                  # catálogo, níveis de serviço, incidentes, mudanças, backup, runbooks/
    ├── finops/                # custos atuais, custo por cliente, custos de IA, alertas
    ├── pesquisa/              # MERCADO, GLOBAIS, OPEN-SOURCE, concorrentes…
    └── img/                   # diagramas SVG usados no README
```

## O que cada pasta de docs precisa ter no início (mínimo útil)

| Pasta       | Mínimo                                                                                                    |
| ----------- | --------------------------------------------------------------------------------------------------------- |
| produto     | visão (1 página), roadmap por marcos, glossário com os termos que confundem                               |
| arquitetura | ADR 0001 (stack), 0002 (dados/multiempresa), 0003 (autenticação), política de licenças                    |
| governanca  | definição de pronto (checklist), padrões de código (idioma, pastas, erros, logs, testes, banco, API, front) |
| seguranca   | regras de segredo, dados pessoais em log, isolamento entre clientes, resposta a incidente                 |
| devops      | ambientes (produção, homologação; nunca dado real em homologação), como publicar e voltar atrás           |
| itil        | o que fazer quando cai, backup e restauração testada, runbooks dos 3 problemas mais prováveis             |
| finops      | quanto custa hoje por mês e por cliente, teto de gasto com IA                                             |

## Padrões que evitam "vibe coding bagunçado"

- Código em inglês, textos de tela no idioma do usuário via i18n (nenhum texto fixo em componente).
- Pastas por domínio; em cada domínio: rota → serviço → repositório.
- Erros num formato único com códigos estáveis (ex.: RFC 9457 problem+json).
- Logs estruturados com redação de dados pessoais.
- Multiempresa com isolamento no banco (ex.: RLS) e **teste de isolamento para cada tabela**.
- Migrações versionadas com ida e volta; ids ordenáveis por tempo.
- Sessão em cookie HttpOnly + proteção CSRF; nada de token em localStorage.
- Orçamento de desempenho (ex.: JS inicial < 200 KB gzip) medido no build.
- Dependências: lista de licenças permitidas na CI e idade mínima de versão no gerenciador de pacotes.
