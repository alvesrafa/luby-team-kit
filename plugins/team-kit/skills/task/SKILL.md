---
name: task
description: Conduz uma tarefa de desenvolvimento até o PR/MR, com ou sem card no Jira e com plano aprovado pelo dev. Use quando o dev pedir para começar, retomar ou resolver um card (ex. ABC-123), uma feature, um bug ou um hotfix que vai virar código, ou para vincular ou criar o card de uma tarefa em andamento.
argument-hint: "[ABC-123 | descrição | vincular ABC-123 | vazio para retomar]"
allowed-tools: Bash(team-kit-log *)
---

# Task

Pedido: $ARGUMENTS

O kit define o processo; o projeto define os detalhes. Quando a documentação do projeto disser como fazer algo, ela vale mais que o padrão daqui. Ela não dispensa a aprovação do plano, os testes, o review, as confirmações do Jira nem as regras de "Banco de produção".

Existe uma aprovação obrigatória: a do plano. Antes dela, entenda o problema. Depois dela, execute sem pedir permissão a cada passo, exceto nos casos de "Banco de produção" e "Quando parar".

Pergunte só quando não encontrar a resposta ou quando errar tiver custo. Em cada pergunta, inclua a resposta que você recomenda. Converse em português, de forma curta.

As skills citadas vêm do plugin `mattpocock-skills`. Se alguma não estiver disponível, faça a etapa você mesmo e avise em uma linha.

Para qualquer leitura, criação, vínculo ou atualização de card, leia antes [jira.md](jira.md). O Jira nunca trava o desenvolvimento: se ele falhar, avise e siga.

## 1. Começar ou retomar

O plano de uma tarefa é o que tem a chave em `Card:` ou a branch atual em `Branch:`. Procure em `.docs/plans/` e `docs/plans/`.

- **`vincular ABC-123`**: siga "Vincular" em [jira.md](jira.md).
- **Chave**: se houver plano para ela, retome. Se a branch atual tiver um plano aberto sem card, pergunte se a chave é dessa tarefa ou de uma nova. Senão, comece pelo card.
- **Descrição**: comece por ela, sem exigir card. Se um plano aberto parecer ser a mesma tarefa, pergunte se é para retomar.
- **Vazio**: retome o plano aberto da branch atual. Se não houver, use a chave no nome da branch. Se também não houver, liste os planos abertos e os cards abertos do dev e pergunte qual é.

Nunca escolha sozinho entre várias tarefas.

### Retomar

1. Leia o plano inteiro, a partir de "Retomada".
2. Troque para a branch do plano, se houver. Se mudanças não commitadas impedirem a troca, pergunte.
3. Compare o plano com `git log` e `git status`. Se divergirem, vale o que está no código: corrija o plano e avise.
4. Mudanças não commitadas podem ser a etapa interrompida. Leia o diff e continue dali, sem descartar nada.
5. Diga em até três linhas o que está feito e o que vem agora. Siga conforme o status:
   - `entendendo`: continue as perguntas, sem repetir as que estão em "Decisões".
   - `aguardando aprovação`: mostre o plano e peça a aprovação.
   - `aprovado`: continue no modo registrado. A aprovação continua valendo.
   - `concluído`: pergunte o que falta.

## 2. Conhecer o projeto

Se `CLAUDE.md` ou `AGENTS.md` tiver um índice de documentação, use-o: abra só os docs cujo "Quando ler" combina com a tarefa. Nunca carregue todos.

Para branch, commit, PR/MR, testes e fluxo de entrega, procure nesta ordem e pare quando achar:

1. O que o índice ou o próprio `CLAUDE.md`/`AGENTS.md` indicar.
2. `.docs/` ou `docs/`, pelos nomes das pastas e arquivos (ex. `git-flow/`, `rules/`, `how-to/`, `workflow/`).
3. `CONTRIBUTING`, `README`, template de PR/MR e CI.
4. Branches, commits e PRs/MRs recentes.
5. Pergunta ao dev.

Se a documentação contradisser a prática recente, mostre a diferença e pergunte qual vale. Leia cada doc quando a etapa precisar dele, não tudo no início.

## 3. Classificar

| Tipo | Critério |
|---|---|
| hotfix | Produção afetada agora |
| curta | Cabe em uma sessão |
| grande | Várias partes independentes, ou não cabe em uma sessão |

Diga o tipo e o motivo em uma linha, sem esperar resposta. O dev corrige se discordar. Só é hotfix se o card ou o dev disser que produção está afetada.

## 4. Entender

Crie o plano já nesta fase, seguindo "Onde salvar", com status `entendendo`, e grave cada decisão assim que ela for tomada.

Leia o código e os docs envolvidos antes de perguntar. Não pergunte o que eles ou o card já respondem.

- **hotfix**: use `diagnosing-bugs` para achar a causa. Pergunte só o que impedir a correção.
- **curta**: faça só as perguntas que mudam o resultado. Se não houver nenhuma, vá direto ao plano.
- **grande**: use `grilling` até não restar decisão em aberto.

Se a tarefa começou sem card, pergunte uma vez, junto com as primeiras dúvidas ou, se não houver, junto com o plano. No hotfix, deixe para o final.

> Tem card no Jira para vincular?
> 1. Sim: me passe a chave
> 2. Não, crie um para mim
> 3. Seguir sem card

Na opção 3, grave `Card: sem card` e não pergunte de novo até "Finalizar".

Se uma resposta revelar uma regra geral do projeto, ofereça registrá-la no doc certo e, se criar um doc, incluir a linha no índice. Sem uma pasta de docs, ofereça o `CLAUDE.md` ou `AGENTS.md`.

## 5. Plano

### Onde salvar

Use `.docs/plans/`; se só existir `docs/plans/`, use essa. Nome do arquivo: `<CHAVE>.md` ou, sem card, `<nome-curto>.md`, só com letras, números, ponto, hífen e sublinhado. O nome não muda se um card for vinculado depois.

A pasta sempre existe: antes de gravar o primeiro plano, garanta isso. Descubra se o plano entra no Git, nesta ordem:

1. `git check-ignore -q <arquivo do plano>` retorna 0: a pasta é ignorada. Plano local.
2. `git ls-files <pasta>` lista planos: o projeto versiona. O plano entra nos commits da tarefa.
3. Nenhum dos dois, ou a pasta não existe: crie `.docs/plans/` se faltar e, dentro da pasta, um `.gitignore` só com `*`. Ela começa ignorada, inclusive esse arquivo. Plano local. Não altere o `.gitignore` da raiz.

### Formato

```markdown
# Título

Card: ABC-123
Tipo: curta
Status: aguardando aprovação
Modo:
Branch:
Base:

## Retomada
Próxima ação:
Em andamento:
Descobertas:
Pendências:

## Problema
## Decisões
## Fora do escopo
## Etapas
- [ ] 1. Resultado verificável - como testar
## Riscos
## Ações externas
- [ ] Ao iniciar: mover o card para <status>
- [ ] Push e PR/MR para <branch base>
- [ ] Comentar no card e mover para <status>
```

Mantenha os nomes dos campos do cabeçalho. Em `Status`, use só `entendendo`, `aguardando aprovação`, `aprovado` ou `concluído`. Sem card, deixe fora os itens do Jira.

Ajuste o tamanho ao tipo: um hotfix cabe em poucas linhas. Na tarefa grande, cada etapa entrega algo que funciona de ponta a ponta e termina em um commit.

### Aprovar

Se o que foi pedido tiver um problema técnico, diga isso antes de apresentar o plano.

Na tarefa grande, recomende uma vez que outro dev revise e entregue um resumo pronto para enviar. É só recomendação: o dev da tarefa pode aprovar e seguir.

Mostre o plano resumido, incluindo "Ações externas", e pergunte:

> Aprova o plano?
> 1. Sim, vai até o fim
> 2. Sim, mas confirma comigo a cada etapa
> 3. Quero ajustar

Não edite código do projeto antes de uma aprovação clara do dev. Depois dela, grave o modo e mude o status para `aprovado`. A aprovação vale também para os itens de "Ações externas", e só para eles.

## 6. Implementar

Se houver mudanças não commitadas que não são desta tarefa, pergunte o que fazer com elas. Crie a branch no padrão do projeto, a partir da base que o fluxo dele indica para o tipo da tarefa, e grave `Branch` e `Base` no plano. Nunca trabalhe na branch principal.

Para cada etapa:

1. Leia as regras e o how-to que se aplicam ao que vai mudar.
2. Implemente, usando `tdd` quando houver comportamento testável.
3. Rode os testes e verificações do projeto que cobrem a mudança.
4. Marque a etapa, atualize "Retomada" e faça o commit no padrão do projeto. Inclua o plano só se ele for versionado.
5. Registre a etapa no arquivo do dia com a skill `timesheet`. Se falhar, avise e siga.

No modo 1, siga para a próxima. No modo 2, pare e pergunte:

> Etapa 1 concluída: <o que foi feito, em uma linha>. Testes: <resultado>. Posso continuar com a etapa 2, <nome>?

### Trocar de contexto

"Retomada" deve bastar para alguém sem esta conversa continuar: próxima ação concreta, o que ficou pela metade, descobertas que não estão no código e perguntas em aberto. Atualize-a ao fim de cada etapa e sempre que parar, inclusive para perguntar. Escreva o estado atual, não um histórico, e nunca inclua senhas ou tokens.

Na tarefa grande, ao fim de uma etapa que encheu o contexto, diga no modo 2:

> Está tudo salvo no plano. Se quiser limpar o contexto, use `/clear` e depois `/team-kit:task`.

No modo 1, siga em frente. Depois de uma compactação, releia o plano e o diff antes de editar qualquer coisa.

## 7. Revisar

Com o código commitado, rode a suíte completa e use `code-review` contra a branch base. Informe o caminho do plano como spec e as regras do projeto como padrão. O commit vem antes porque o review compara commits.

Corrija erros, falhas de segurança e desvios do plano, rode os testes de novo e faça o commit das correções. Liste sugestões de estilo ou melhoria sem aplicá-las.

## 8. Finalizar

Se o plano estiver sem card, faça a pergunta do card mais uma vez. Se o dev seguir sem, registre "sem card" na descrição do PR/MR.

No modo 2, confirme antes. Execute só os itens aprovados em "Ações externas":

1. Faça o push e abra o PR/MR no template do projeto, com o resumo do plano, usando a ferramenta do host do `git remote` (`gh`, `glab` etc.). Se ela não estiver disponível, entregue o link e o texto.
2. Atualize o card.
3. Marque no plano os itens que deram certo e mude o status para `concluído`. Se o plano for versionado, faça commit e push dele.
4. Registre a tarefa como finalizada com a skill `timesheet` e mostre o texto.

Se algum item falhar, diga qual foi, deixe-o desmarcado, mantenha o status `aprovado` e siga com os outros. Nunca faça merge nem deploy.

## Banco de produção

Vale sempre, em qualquer etapa ou modo. Nenhuma aprovação anterior nem doc do projeto dispensa estas regras.

- Antes de conectar, confirme host e banco pela configuração em uso, sem exibir senhas. Se não der para ter certeza de que não é produção, trate como produção.
- Prefira local, homologação ou uma réplica. Use produção só quando a resposta não estiver em outro lugar.
- **Leitura**: mostre o ambiente e as consultas exatas e espere o "ok", que vale só para elas. Use usuário ou transação somente leitura, colunas escolhidas, filtro, limite de linhas e timeout. Avise se puder pesar ou travar tabela. Não traga dados pessoais sem necessidade.
- **Escrita**: nunca execute, nem com "ok". Isso inclui `INSERT`, `UPDATE`, `DELETE`, DDL, migration, seed, procedure que grava e comando ou job da aplicação que altere dados. Entregue ao dev o script para revisar e rodar, com um `SELECT` que mostre as linhas afetadas, transação, conferência da quantidade e forma de desfazer.
- Testes automatizados nunca rodam apontando para produção.

## Quando parar

Pare e pergunte, em qualquer modo, quando:

- faltar uma regra de negócio que o plano e os docs não cobrem;
- a solução precisar mudar uma decisão ou o escopo aprovado;
- for preciso apagar dados, rodar migration destrutiva, acessar produção ou mexer em credenciais;
- o mesmo teste continuar falhando depois de duas tentativas de correção;
- a tarefa for maior do que a classificação indicava.

Diga o que encontrou, o que recomenda e o que muda no plano. Fora desses casos, decida, registre em "Decisões" e siga. Nunca remova nem enfraqueça um teste só para ele passar.
