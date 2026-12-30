# team-kit

Leva uma tarefa até o PR/MR, com ou sem card no Jira, com uma aprovação obrigatória: a do plano. O kit define o processo; cada projeto define os detalhes na própria documentação.

## Instalar

```
claude plugin install team-kit --marketplace https://github.com/alvesrafa/luby-team-kit.git --config timesheet_dir="$HOME/lancamentos"
```

O comando registra o marketplace, instala o kit e as skills do Matt Pocock e define a pasta dos lançamentos diários. É preciso ter acesso de leitura ao repositório, com as credenciais do Git já salvas. Vale para todos os projetos da máquina.

Depois, abra o Claude Code, rode `/mcp` e faça login no Jira. Se você já usa outra conexão da Atlassian, basta uma delas.

Para trocar a pasta: `/plugin configure team-kit@team-kit`.

## Uso

| Comando | O que faz |
|---|---|
| `/team-kit:task descrição da tarefa` | Começa sem card |
| `/team-kit:task ABC-123` | Começa ou retoma um card |
| `/team-kit:task` | Retoma a tarefa da branch atual ou lista as abertas |
| `/team-kit:task vincular ABC-123` | Vincula um card em qualquer etapa |
| `/team-kit:chat assunto ou problema` | Ajuda a pensar, investigar e testar, sem PR/MR |
| `/team-kit:timesheet` | Registra e mostra o que foi feito hoje na tarefa atual |
| `/team-kit:timesheet dia` | Mostra todos os lançamentos de hoje |
| `/team-kit:timesheet dia 2026-12-30` | Mostra os lançamentos de uma data |

Fluxo: tarefa → dúvidas → plano → **aprovação** → implementação → review → PR/MR → registro do dia.

Ao aprovar, escolha entre ir até o fim ou confirmar a cada etapa. Nos dois modos, o agente para se faltar uma regra de negócio, se o escopo mudar ou se houver risco para dados ou produção.

O kit instrui o agente a nunca fazer merge, deploy nem lançamento no timesheet. É instrução, não bloqueio: proteja a branch principal no Git.

## Chat

Use `/team-kit:chat` para mapear um fluxo, entender um problema relatado ou decidir como testar algo. O agente lê código, roda comandos e consulta o banco, mas não edita o projeto nem faz commit, PR/MR ou deploy. Fora de produção, ele pede confirmação antes de gravar dados.

Se valer guardar, o resultado vai para uma nota em `.docs/notes/`, ignorada pelo Git quando a pasta é criada pelo kit. Se virar código, a nota serve de ponto de partida para `/team-kit:task`.

## Banco de produção

Vale para `task` e `chat`, em qualquer modo. O agente mostra cada consulta e espera o "ok" antes de ler. Ele nunca grava: entrega o script para o dev revisar e rodar. Na dúvida sobre o ambiente, trata como produção.

Isso é instrução, não bloqueio: use um usuário de banco somente leitura.

## O que o projeto pode definir

Nada é obrigatório. O agente aproveita o que existir:

- `CLAUDE.md` ou `AGENTS.md` com um índice "Doc / Quando ler" apontando para `.docs/`.
- Docs de git flow, regras, arquitetura e how-to.
- `.docs/workflow/jira.md` com as particularidades do Jira. Veja `exemplo/jira.md`.

## Planos e retomada

O plano fica em `.docs/plans/` e guarda decisões, etapas feitas e a próxima ação. Se o projeto versiona essa pasta, ele entra nos commits. Se a pasta não existir, o agente a cria já ignorada, com um `.gitignore` interno contendo `*`. Para passar a versionar, apague esse arquivo e faça o commit dos planos.

Depois de `/clear` ou em uma sessão nova, rode `/team-kit:task`. Um hook avisa o agente sobre o plano aberto ao iniciar, limpar ou compactar a sessão.

Um plano local não vai para outra máquina, clone ou worktree, e `git clean -fdx` o apaga.

## Lançamentos diários

Ao fim de cada etapa, de cada tarefa e de cada investigação da `chat`, o kit grava o que foi feito em `<pasta>/AAAA-MM-DD.md`, que junta as tarefas de todos os projetos. Cada tarefa tem uma entrada por dia, atualizada a cada registro, só com o trabalho daquele dia. Perguntas rápidas na `chat` não geram lançamento. Anotações fora das entradas são preservadas.

O kit não registra horas nem lança no sistema de timesheet.

## Manter o kit

Aumente `version` em `plugins/team-kit/.claude-plugin/plugin.json` e faça o push. Cada dev atualiza com:

```
claude plugin marketplace update team-kit
claude plugin update team-kit@team-kit
```

`exemplo/settings.json` pode ir para o `.claude/settings.json` de um projeto para declarar que ele usa o kit. Isso não instala nada: cada dev ainda roda o comando de instalação.

Para testar mudanças locais em uma sessão: `claude --plugin-dir ./plugins/team-kit`.
