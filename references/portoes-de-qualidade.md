# Portões de qualidade

Nada entra no ramo principal, e nada é anunciado ao dono, sem passar por aqui.

## Antes de juntar um ramo

- [ ] Relatório do agente lido inteiro: desvios, decisões e propostas de contrato anotados.
- [ ] Diff de arquivos sensíveis conferido: CI, lockfile, configuração do workspace, `.gitignore`, Dockerfiles.
- [ ] Nenhuma pasta de contrato alterada por agente de construção.
- [ ] Dependências novas: licença na lista permitida; versão com idade mínima (sem exceções para pacotes recém
      publicados: troque pela versão anterior).
- [ ] Nenhum segredo, `.env` real ou arquivo local de credencial no ramo.
- [ ] Format, lint, tipos, testes e build rodados **pelo orquestrador**, não só pelo agente.
- [ ] Para telas: abra pelo menos 3 capturas (computador claro, computador escuro, celular) e avalie como diretor de arte.

## Depois de juntar

- [ ] Lockfile regenerado em caso de conflito (nunca editado à mão).
- [ ] Tudo verde de novo no principal; enviar e conferir a CI.
- [ ] Worktrees dos agentes fora do Git (`.gitignore`).

## Publicação

- [ ] Script reproduzível; o código enviado é o do commit (sem alterações pendentes).
- [ ] Imagens construídas no servidor (nada pesado na máquina do dono).
- [ ] Segredos gerados no servidor; uma cópia só local, nunca impressa no terminal.
- [ ] A conexão de banco da aplicação **não** é a do dono do banco.
- [ ] Teste manual do caminho principal em produção: saúde, login, leitura, escrita, proteção contra requisição
      forjada, cookie com HttpOnly/Secure.
- [ ] Agente de QA disparado; P1 e P2 corrigidos antes de anunciar como "pronto".

## Definição de pronto (resumo)

Funciona em produção, tem teste automático, passou na revisão, está documentado onde o próximo vai procurar, e o
acompanhamento foi atualizado.
