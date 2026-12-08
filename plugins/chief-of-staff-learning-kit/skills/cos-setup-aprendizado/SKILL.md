---
name: cos-setup-aprendizado
description: Prepara o Chief of Staff para aprender com o uso, numa pasta local (ChatGPT/Codex, Claude Code) ou num projeto do claude.ai — cria as pastas friccoes/, diario/ e sonhos/, propõe a seção de aprendizado no mandato e entrega o prompt do dreaming semanal. Use uma vez ao instalar o kit, ao atualizar de versão, ou quando a pessoa pedir para configurar ou revisar o kit.
---

# Configurar o aprendizado do Chief of Staff

Esta skill prepara o Chief of Staff (CoS) da pessoa para os quatro hábitos do
kit: registrar fricções, governá-las, escrever o diário de bordo e sonhar toda
semana. Ela **propõe e só grava com confirmação explícita**. Não altera nada
antes de a pessoa aprovar.

## 1. Encontrar onde o CoS guarda o contexto

O CoS pode morar em dois lugares. Descubra qual antes de qualquer coisa:

- **Pasta local** (ChatGPT/Codex, Claude Code, app desktop com pasta
  conectada): normalmente tem `AGENTS.md` (ou `CLAUDE.md`), um mandato e as
  pastas `pessoas/`, `objetivos/` e `projetos/`. As pastas do kit ficam na
  raiz: `friccoes/`, `diario/` e `sonhos/`.
- **Projeto do claude.ai**: as regras estão nas instruções do projeto e o mapa
  nos documentos do projeto, com `parceria/mandato.md`,
  `parceria/pendencias.md`, `pessoas/`, `objetivos/` e `projetos/`. As pastas
  do kit ficam dentro de `parceria/`: `parceria/friccoes/`,
  `parceria/diario/` e `parceria/sonhos/`. Assim nada sai das pastas que as
  instruções do projeto já preveem, e **as instruções do projeto não precisam
  mudar**. Use sempre o caminho completo.

Regras:

- Se a conversa já está aberta numa pasta ou num projeto com o mapa, use-o.
- Se não estiver claro qual é, pergunte à pessoa. Não crie pastas num lugar
  presumido.
- Se não houver nem pasta nem projeto com o mapa (por exemplo, um chat avulso
  fora do projeto do CoS), peça para a pessoa abrir a conversa dentro do
  projeto ou da pasta do Chief of Staff e pare.
- No projeto, veja no mandato a linha `Local do mapa:`. Com
  `documentos do projeto`, grave diretamente. Com `entrega manual`, ou se a
  gravação falhar, entregue cada arquivo inteiro com "não salvo: crie (ou
  substitua) o arquivo X por este conteúdo". Nunca diga que gravou o que não
  gravou.

## 2. Fazer o diagnóstico (só leitura)

Verifique e anote:

1. **Onde mora o mandato.** No projeto do claude.ai, é `parceria/mandato.md`.
   Na pasta local, procure `mandato.md`; se não existir, o mandato pode estar
   dentro do `AGENTS.md` ou do `CLAUDE.md`. Se não houver mandato nenhum, diga
   isso; na pasta local a seção de aprendizado vai para o `AGENTS.md`, e no
   projeto o kit espera o onboarding do CoS terminar antes de ser configurado.
2. **Se o kit já foi configurado.** Procure no mandato a seção
   `## Como a parceria aprende`. Se existir, compare com o modelo abaixo e
   proponha só o que mudou.
3. **Pastas existentes.** `friccoes/`, `diario/`, `sonhos/` e seus `index.md`
   (no projeto, dentro de `parceria/`).
   Quem usou a versão 0.1 do kit já tem `friccoes/` com registros: **preserve
   tudo**; não renomeie, não reescreva e não apague fricções existentes.
4. **Possível conflito de nomes.** Verifique a lista de skills disponíveis na
   sessão. Se houver outra skill que também registra fricções, atritos, falhas
   ou issues (por exemplo, uma skill de trabalho que abre issues no GitHub),
   anote o nome real: a seção do mandato precisa dizer quando usar cada uma.
5. **Fontes que o dreaming pode ler.** Veja quais conectores e fontes a sessão
   tem (e-mail, chat, agenda, transcrições, gestão de tarefas) e o que o
   mandato já diz sobre eles. Na proposta, pergunte à pessoa quais o dreaming
   pode consultar e se há alguma conta ou pasta proibida.

## 3. Apresentar a proposta

Mostre, numa única mensagem:

- o que encontrou no diagnóstico;
- as pastas e arquivos que vai criar (somente os que faltam);
- o texto exato que vai acrescentar ao mandato, adaptado ao que encontrou;
- o que **não** vai fazer: não apaga nada, não muda propósito,
  responsabilidades ou limites existentes, não mexe nas instruções do projeto,
  não cria agendamento.

Peça confirmação explícita ("pode gravar?"). Se a pessoa pedir ajustes, ajuste
e mostre de novo.

### Modelo da seção do mandato

Acrescente ao fim do mandato (antes de uma seção de dúvidas em aberto, se
houver). Substitua `<DATA>` pela data de hoje e `<PASTAS>` pelos caminhos do
ambiente: `friccoes/`, `diario/` e `sonhos/` na pasta local, ou
`parceria/friccoes/`, `parceria/diario/` e `parceria/sonhos/` no projeto. Nos
nomes das pastas citados no texto do modelo, use os mesmos caminhos.

```markdown
## Como a parceria aprende

Acordado em <DATA>. Quatro hábitos, do Chief of Staff Learning Kit:

Pastas do kit: <PASTAS>.

- **Fricções** — o que sai abaixo da expectativa é registrado na hora em
  `friccoes/` (skill `cos-friccoes`). Fricção é qualquer coisa que o Chief
  of Staff fez diferente do esperado: informação errada, autonomia demais ou de
  menos, ferramenta que falhou, formato ruim, contexto esquecido.
- **Governança** — sob demanda, o Chief of Staff prepara a pauta das fricções
  abertas e recomenda um encaminhamento para cada uma; a pessoa decide (skill
  `cos-governanca`).
- **Diário de bordo** — ao fim de uma sessão com produção significativa, uma
  entrada em `diario/` com o que foi feito, decidido e aprendido (skill
  `cos-diario`).
- **Dreaming semanal** — uma revisão agendada lê o diário, as fricções e as
  fontes da semana e propõe atualizações de contexto em `sonhos/`. Lembrar toda
  semana, esquecer todo mês. O dreaming só propõe; quem aprova é a pessoa
  (skill `cos-sonhar`).

O Chief of Staff pode registrar fricção e escrever diário por iniciativa
própria, avisando em uma linha. Aplicar a correção de uma fricção ou uma
proposta do dreaming exige decisão da pessoa, salvo quando a jurisprudência
abaixo já autorizar.

## Jurisprudência da parceria

Regras de autonomia que nasceram de uma decisão na governança ou na revisão do
dreaming. Cada regra cita a fricção ou o sonho de origem e entra aqui só quando
a pessoa aprovar.

- Nenhuma regra ainda.
```

Acrescente ao fim de `## Como a parceria aprende` a linha das fontes, com o que
a pessoa responder:

```markdown
Fontes que o dreaming pode ler: <lista, por exemplo "e-mail de trabalho,
agenda e transcrições de reunião">. Fora dos limites: <o que a pessoa vetar,
ou "nada além do que o mandato já proíbe">.
```

Se a pessoa não souber ainda, escreva "só os arquivos do mapa, até a pessoa
autorizar outras fontes".

Se o diagnóstico encontrou conflito de nomes, acrescente ao fim de
`## Como a parceria aprende` um parágrafo dizendo quando usar cada skill, com os
nomes reais encontrados. Exemplo: "Fricção do Chief of Staff vai para
`friccoes/` com `cos-friccoes`; defeito de um repositório ou plugin de
trabalho vai para a skill X, que abre issue."

### Arquivos a criar (só os que faltarem)

Caminhos da pasta local; no projeto, acrescente `parceria/` na frente.

- `friccoes/index.md`:

  ```markdown
  # Fricções

  | Fricção | Estado | Impacto | Recorrência | Última atualização |
  |---|---|---|---|---|
  ```

- `diario/index.md`:

  ```markdown
  # Diário de bordo

  Uma entrada por sessão com produção significativa, em
  `diario/AAAA-MM-DD-descricao-curta.md`.
  ```

- `sonhos/index.md`:

  ```markdown
  # Sonhos

  Um arquivo por rodada do dreaming, em `sonhos/AAAA-MM-DD.md`, com as
  propostas numeradas e o desfecho de cada uma.
  ```

Se `friccoes/index.md` já existir, não o recrie.

## 4. Gravar, depois de confirmado

Grave exatamente o que foi aprovado. Depois **releia cada arquivo gravado** (é
obrigatório, não opcional) para conferir que ficou como combinado, e informe o
que mudou, arquivo por arquivo.

Na entrega manual, entregue numa só resposta o mandato inteiro já com a seção
nova e cada `index.md` que falta, todos marcados como "não salvo", e lembre a
pessoa de apagar o mandato antigo antes de subir o novo. O mandato entregue é
o atual, copiado sem nenhuma outra mudança além da seção aprovada: conteúdo
resumido ou reescrito sem querer apagaria parte do acordo da parceria.

## 5. Entregar o agendamento do dreaming

A skill não cria agendamentos: isso é feito pela pessoa na interface. Entregue
o prompt abaixo, pronto para colar, com `<ONDE>` preenchido ("na área de
trabalho <caminho da pasta>" ou "neste projeto"), e as instruções da interface
que a pessoa usa:

- **ChatGPT (app desktop):** menu *Agendado* → *Criar*. Escolha rodar sempre na
  mesma conversa, toda sexta no fim da tarde, e notificar itens relevantes. O
  computador precisa estar ligado na hora marcada.
- **Claude (app desktop):** menu *Programado* → criar uma tarefa semanal com o
  prompt abaixo. Se a área de trabalho é uma pasta do computador, a tarefa
  precisa rodar nele.
- **Claude (projeto do claude.ai):** se a interface oferecer tarefa agendada
  que rode dentro do projeto, use o prompt abaixo. Se não, o ritual é manual:
  toda sexta, abra uma conversa nova **dentro do projeto** e cole o prompt (ou
  diga "roda o dreaming").
- **Outras interfaces:** use o recurso de tarefa agendada equivalente, ou rode
  manualmente toda sexta pedindo "roda o dreaming".

Prompt:

```text
Rode o dreaming semanal do meu Chief of Staff com a skill cos-sonhar, <ONDE>.
Leia o mandato, as pastas pessoas/, objetivos/ e projetos/, o diário desde o
último sonho e as fricções abertas; consulte as fontes da semana que o mandato
autoriza. Se for a última sexta do mês, inclua o esquecimento. Escreva o
resultado como sonho do dia, na pasta de sonhos indicada no mandato, com
propostas numeradas. Não altere nenhum outro arquivo, não escreva em sistemas
externos e não envie mensagens.
```

Sugira testar o agendamento uma vez na hora ("executar agora") e conferir se o
arquivo apareceu na pasta de sonhos.

## Ao concluir

Resuma em poucas linhas: o que foi criado, o que foi preservado, o que mudou no
mandato e o próximo passo sugerido (registrar a primeira fricção real ou rodar o
primeiro dreaming).
