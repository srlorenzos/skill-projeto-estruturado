# Acompanhamento do projeto

> **Este é o único documento que o dono precisa ler.** Atualizado a cada avanço: situação, decisões, o que foi
> feito e o que vem a seguir. Não é preciso acompanhar o chat.

**Atualizado em:** DD/MM/AAAA, HHh (fuso)

**Página visual de andamento:** <link da página>

---

## 1. Onde estamos

**Meta atual: Marco 1, <resultado em uma frase>.**

**Para o piloto em <cliente>** (depois do Marco 1): <o que o piloto exige, em uma frase>.

| Etapa                                   | Situação        |
| --------------------------------------- | --------------- |
| Servidor preparado                      | ✅ pronto       |
| Pesquisa                                | ✅ pronta       |
| Organização do projeto                  | ✅ pronta       |
| Contrato entre telas e servidor         | 🔄 em andamento |
| Servidor                                | ⏳ próximo      |
| Visual                                  | ⏳ próximo      |
| Publicar e testar no navegador          | ⏳ depois       |

**Andamento:** Marco 1 ≈ NN%. Até o piloto ≈ NN% (explique se caiu).

### Onde ver agora

| Endereço | O que é | Como entrar |
| -------- | ------- | ----------- |
| <url>    | <real ou demonstração> | <usuário; onde está a senha, nunca a senha> |

---

## 2. Equipe

| Papel        | O que faz |
| ------------ | --------- |
| Orquestrador | planeja, escreve o contrato, revisa tudo, junta, publica, atualiza este documento |
| Plataforma   | servidor, banco, login, permissões, testes |
| Interface    | design, telas, animações, acessibilidade |
| QA           | usa o sistema publicado no computador e no celular e relata defeitos |

---

## 3. Decisões tomadas (registro permanente)

As mais recentes no topo. Decisões técnicas detalhadas em `docs/arquitetura/adr`.

| Data  | Decisão | Quem |
| ----- | ------- | ---- |
| DD/MM | **<decisão em negrito>** e o porquê em uma frase. [ADR-000N](docs/arquitetura/adr/…) | Dono / Claude |

---

## 4. Diário do que foi feito

### DD/MM/AAAA

- <fato verificável, com número quando houver: "186 testes, 74 de isolamento">

---

## 5. Perguntas para o dono (não travam nada)

| #   | Pergunta | Padrão adotado enquanto isso |
| --- | -------- | ---------------------------- |
| 1   | <pergunta> | <o que está sendo feito sem a resposta> |

---

## 6. Onde está cada coisa

| Quero ver…                         | Arquivo |
| ---------------------------------- | ------- |
| O que é o produto                  | README.md |
| Visão, módulos, escopo             | docs/produto/VISAO-DO-PRODUTO.md |
| Marcos e datas                     | docs/produto/ROADMAP.md |
| Pedidos do cliente piloto          | docs/produto/REQUISITOS-<CLIENTE>.md |
| Por que cada escolha técnica       | docs/arquitetura/adr |
| Regras de qualidade                | docs/governanca |
| Custos                             | docs/finops |
| Operação (incidentes, backup)      | docs/itil |
