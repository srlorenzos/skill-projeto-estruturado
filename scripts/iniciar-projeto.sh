#!/usr/bin/env bash
# Cria a estrutura de um projeto novo no padrão da skill projeto-estruturado.
# Uso: bash iniciar-projeto.sh <pasta-do-projeto> "<Nome do Projeto>"
# Não sobrescreve arquivos existentes. Não faz commit nem push.
set -euo pipefail
ALVO=${1:?informe a pasta do projeto}
NOME=${2:-"Nome do Projeto"}
SKILL="$(cd "$(dirname "$0")/.." && pwd)"
HOJE=$(date +%d/%m/%Y)
ISO=$(date +%Y-%m-%d)

mkdir -p "$ALVO"
cd "$ALVO"
mkdir -p .github/workflows .github/ISSUE_TEMPLATE apps packages infra \
  docs/{produto,arquitetura/adr,governanca,seguranca,devops,itil/runbooks,finops,pesquisa,img}

copia() { [ -e "$2" ] || { mkdir -p "$(dirname "$2")"; sed -e "s/Nome do Projeto/$NOME/g" -e "s#DD/MM/AAAA#$HOJE#g" -e "s/AAAA-MM-DD/$ISO/g" "$1" > "$2"; echo "  + $2"; }; }
nota() { [ -e "$1" ] || { printf '%s\n' "$2" > "$1"; echo "  + $1"; }; }

echo "Estrutura de $NOME em $(pwd)"
copia "$SKILL/templates/ACOMPANHAMENTO.md" ACOMPANHAMENTO.md
copia "$SKILL/templates/ROADMAP.md" docs/produto/ROADMAP.md
copia "$SKILL/templates/REQUISITOS.md" docs/produto/REQUISITOS-PILOTO.md
copia "$SKILL/templates/adr.md" docs/arquitetura/adr/0000-modelo.md
copia "$SKILL/templates/ci.yml" .github/workflows/ci.yml
copia "$SKILL/templates/andamento.html" docs/andamento.html

nota README.md "# $NOME

> Acompanhamento do projeto: [ACOMPANHAMENTO.md](ACOMPANHAMENTO.md)

O que é, para quem, e o problema que resolve, em linguagem simples.

## Mapa do repositório

| Pasta | O que tem |
| ----- | --------- |
| apps/ | o que roda (servidor, telas) |
| packages/ | código compartilhado (contrato, regras, design) |
| infra/ | publicação e ambientes |
| docs/ | produto, decisões, governança, segurança, operação, custos, pesquisa |"
nota docs/produto/VISAO-DO-PRODUTO.md "# Visão do produto

Posicionamento, para quem, princípios, módulos, escopo do Marco 1 e o que fica de fora."
nota docs/produto/GLOSSARIO.md "# Glossário

| Termo | Significado |
| ----- | ----------- |"
nota docs/arquitetura/README.md "# Arquitetura

Camadas do sistema e índice de decisões.

| ADR | Decisão | Status |
| --- | ------- | ------ |"
nota docs/governanca/DEFINICAO-DE-PRONTO.md "# Definição de pronto

- [ ] Funciona em produção
- [ ] Tem teste automático e a CI está verde
- [ ] Passou na revisão do orquestrador
- [ ] Documentado onde o próximo vai procurar
- [ ] ACOMPANHAMENTO.md atualizado"
nota docs/governanca/PADROES-DE-CODIGO.md "# Padrões de código

Idioma do código e da tela, estrutura de pastas, erros, logs, testes, banco, API, front-end. Veja a referência da skill: estrutura-do-repositorio.md."
nota docs/seguranca/README.md "# Segurança

Segredos nunca no Git. Dados pessoais nunca em log. Isolamento entre clientes testado por tabela."
nota docs/finops/README.md "# Custos

| Item | R\$/mês |
| ---- | ------ |"
nota docs/itil/README.md "# Operação

Incidentes, mudanças, backup e restauração testada, runbooks em runbooks/."
nota .gitignore "node_modules/
dist/
coverage/
.env
.env.*
!.env.exemplo
*.log
.claude/worktrees/"
echo "Pronto. Próximo passo: Fase 1 (pesquisa) e Fase 3 (primeiros ADRs)."
