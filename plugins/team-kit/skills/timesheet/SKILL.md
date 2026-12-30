---
name: timesheet
description: Registra o que foi feito hoje em uma tarefa no arquivo diário de lançamentos do dev e mostra o resumo do dia. Use ao concluir uma etapa, tarefa ou investigação, ou quando o dev pedir o texto do timesheet, o resumo do dia ou os lançamentos de uma data.
argument-hint: "[ABC-123 | dia | dia AAAA-MM-DD]"
allowed-tools: Bash(team-kit-log *)
---

# Timesheet

Pedido: $ARGUMENTS

Diretório de lançamentos: `${user_config.timesheet_dir}`

Cada dia tem um arquivo `AAAA-MM-DD.md`, que junta as tarefas de todos os projetos. Leia e grave só pelo comando `team-kit-log`, que atualiza a entrada da tarefa em vez de duplicá-la.

Se o diretório acima estiver vazio ou não configurado, ou se o comando falhar, não trave a tarefa: entregue o texto na conversa, diga o motivo e, se faltar configurar, oriente a definir o diretório em `/config`.

## Mostrar o dia

Se o pedido for `dia`, com ou sem data:

```
team-kit-log ler '<diretório>' [AAAA-MM-DD]
```

Entregue em um bloco para copiar, agrupado por projeto e sem os comentários HTML. Não altere o arquivo.

## Registrar uma tarefa

Se o registro vier da skill `chat`, a tarefa é o assunto investigado, não o plano da branch atual. Senão, descubra a tarefa pelo pedido, pela conversa ou pelo plano em `.docs/plans/` ou `docs/plans/` com a branch atual em `Branch:`. Se continuar em dúvida, pergunte.

Descreva **só o que foi feito hoje**, para o mesmo trabalho não ser lançado em dois dias. Fontes: as etapas concluídas hoje nesta tarefa, os commits do dev de hoje e as mudanças ainda não commitadas dela. Investigação feita nesta conversa também entra: o que se quis descobrir, o que foi verificado e a conclusão, sem apresentar hipótese como fato. Reunião e outros trabalhos feitos fora daqui só entram se o dev contar.

Antes de gravar, leia o dia. Se a tarefa já tiver entrada, escreva um texto único que cubra o dia todo e preserve o que o dev acrescentou à mão, porque a entrada é substituída.

```
team-kit-log registrar '<diretório>' '<id>' '<situação>' '<título>' '<texto>'
```

- **id**: nome do arquivo do plano, sem `.md` e sem acentos. Não muda se um card for vinculado depois. Sem plano, use a chave do card ou o nome da branch, trocando `/` por `-`. Na `chat`, use a chave do card, se houver, com o sufixo `-investigacao`; senão, o nome da nota ou um nome curto do assunto. Se o dia já tiver uma entrada dessa investigação, reutilize o id dela.
- **situação**: `finalizada` se a tarefa foi concluída ou a pergunta da investigação foi respondida; senão, `em andamento`.
- **título**: `ABC-123 - Título` ou, sem card, só o título.
- **texto**: de uma a três frases para quem não conhece o código. Resultado antes de detalhe técnico, sem nome de arquivo ou função.

Use aspas simples em todos os argumentos e não use apóstrofo dentro deles.

Não inclua nem estime horas. Não inclua senhas, tokens nem dados pessoais.

Ao registrar uma etapa ou investigação, confirme em uma linha. Ao concluir a tarefa ou quando o dev chamar esta skill, mostre também o texto gravado:

```
Tarefa finalizada: ABC-123 - Título

Para lançamento:
O que foi feito.
```

Não lance no sistema de timesheet: o dev revisa, informa as horas e lança.
