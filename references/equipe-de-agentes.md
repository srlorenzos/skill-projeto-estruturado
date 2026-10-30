# Equipe de agentes

## Papéis

| Papel         | Modelo          | Faz                                                                                   |
| ------------- | --------------- | ------------------------------------------------------------------------------------- |
| Orquestrador  | o mais forte    | entende o dono, decide, escreve contrato, revisa, junta, publica, atualiza acompanhamento |
| Pesquisador   | barato          | pesquisa com fontes e citações; um tema por agente, vários em paralelo                |
| Plataforma    | barato          | servidor, banco, autenticação, isolamento, testes de integração                        |
| Interface     | barato          | design system, telas, movimento, acessibilidade, modo demonstração                    |
| Arquiteto     | barato          | versão nova do contrato a partir dos requisitos (o orquestrador revisa)                |
| QA            | barato          | usa o sistema publicado no navegador e relata defeitos; não altera código             |

Regras: cada agente que escreve código trabalha em **worktree/ramo próprio**, faz commits pequenos e **não faz
push**. O orquestrador revisa e junta. Nunca dois agentes nos mesmos arquivos. Antes de lotes grandes, confira a cota
de uso.

## Esqueleto de briefing (copie e preencha)

```
Você é o <papel> do <produto> (<uma frase do que é>). Padrão: <nível de qualidade esperado>.

Você está num worktree próprio. Commits pequenos (Conventional Commits), sem push. NÃO mexa em <pastas de outros>.
Se o contrato precisar mudar, não mude: anote no relatório.

LEIA ANTES: <README, padrões de código, definição de pronto, ADRs relevantes, contrato>.

Ambiente: <SO, shell, versões>; portas próprias (<porta>); sem <recursos proibidos na máquina do dono>;
mate só processos que você iniciou.

ENTREGAS
1. <entrega verificável>
2. ...
N. Comandos verdes antes do último commit: <format, lint, typecheck, test, build>.

Dependências: só licenças <lista>; nada publicado há menos de <N> dias.

RELATÓRIO FINAL (curto): entregue; como rodar; resultados (testes, cobertura, tamanho); desvios e decisões;
propostas de contrato; pendências; ramo e hash do último commit.
```

## Briefing de QA (modelo)

```
Você é o QA do <produto>. Teste a PRODUÇÃO como um usuário exigente. NÃO altere código.
Alvos: <URLs>; credenciais em <arquivo local> — leia só dentro do script, nunca imprima nem grave em captura.
Ferramenta: <Playwright headless; sem GPU se for o caso>.
Roteiro (computador e celular, claro e escuro): login certo/errado/sessão; navegação; fluxo principal de ponta a
ponta; persistência após recarregar; permissões (perfil só-leitura não altera); erros amigáveis; console sem erro;
textos em outro idioma vazando; estouro no celular; alvos de toque pequenos; contraste; animação travando.
Limpe o que criar. Capturas só dos defeitos (máx. 10).
RELATÓRIO: defeitos por gravidade (P1 bloqueia, P2 atrapalha muito, P3 incomoda, P4 cosmético) com onde, passos,
esperado x obtido e captura; nota 0–10 por área; 5 melhorias de maior impacto.
```

## Briefing de pesquisa (modelo)

```
Pesquise <tema> para <produto>. Fontes primárias primeiro (sites oficiais, documentação, avaliações de usuários com
link). Para cada concorrente: o que faz bem, o que os usuários reclamam (citação literal + link), preço público.
Para open source: licença exata e o que ela permite (uso em SaaS, revenda, cópia de código).
Saída: docs/pesquisa/<ARQUIVO>.md em <idioma>, com tabela-resumo no topo e seção "o que adotar" e "o que evitar".
Diga claramente o que não encontrou. Não invente.
```
