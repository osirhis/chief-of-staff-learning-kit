# Chief of Staff Learning Kit

Quatro hábitos para o seu Chief of Staff de IA aprender com o uso, mantendo o
julgamento humano no centro. Faz parte da mentoria de Chief of Staff (aula 4,
Decisions).

| Skill | O que faz |
|---|---|
| `cos-setup-aprendizado` | Prepara a área de trabalho: cria `friccoes/`, `diario/` e `sonhos/`, propõe a seção de aprendizado no seu mandato e entrega o prompt do dreaming semanal. **Comece por aqui.** |
| `cos-friccoes` | Registra o que saiu diferente do esperado, na hora, com o contexto da conversa. |
| `cos-governanca` | Prepara a pauta das fricções abertas com recomendações; você decide o encaminhamento de cada uma. Decisões repetidas viram jurisprudência no mandato. |
| `cos-diario` | Ao fim de uma sessão com produção significativa, registra o que foi feito, decidido e aprendido. |
| `cos-sonhar` | Dreaming semanal: lê o diário, as fricções e as fontes da semana e propõe atualizações de contexto. Lembra toda semana, esquece todo mês. Só propõe; quem aprova é você. |

Funciona em dois lugares:

- **Pasta local** (ChatGPT/Codex ou Claude Code): o mapa do Chief of Staff
  mora numa pasta do computador, com `AGENTS.md` ou `CLAUDE.md`.
- **Projeto do claude.ai** (nuvem): o mapa mora nos documentos do projeto, com
  `parceria/mandato.md`. As pastas do kit ficam dentro de `parceria/`, e as
  instruções do projeto não precisam mudar.

## Como os hábitos se encaixam

1. No dia a dia, algo sai errado → **fricção** registrada.
2. Quando houver tempo → **governança**: você decide o que corrigir.
3. Ao fim de uma sessão importante → **diário de bordo**.
4. Toda sexta → **dreaming**: o Chief of Staff lê a semana e propõe o que
   lembrar e o que esquecer. Você revisa e aprova.
5. Quando você aprova o mesmo tipo de coisa várias vezes, a regra vai para a
   **jurisprudência** do mandato, e o Chief of Staff ganha autonomia ali.

Tudo fica na pasta da sua área de trabalho ou nos documentos do seu projeto. O kit não envia dados para lugar
nenhum e não altera o seu mandato sem sua confirmação.

## Instalar

### ChatGPT / Codex (app desktop)

1. Em **Plugins**, clique em **Adicionar** → **Adicionar marketplace**.
2. Cole na origem: `https://github.com/osirhis/chief-of-staff-learning-kit`
3. Instale o plugin **Chief Of Staff Learning Kit**.

### Claude Code

```text
/plugin install chief-of-staff-learning-kit --marketplace osirhis/chief-of-staff-learning-kit
```

Ou em dois passos:

```text
/plugin marketplace add osirhis/chief-of-staff-learning-kit
/plugin install chief-of-staff-learning-kit@chief-of-staff-learning
```

Para receber atualizações automaticamente: em `/plugin`, aba **Marketplaces**,
selecione `chief-of-staff-learning` e ative **Enable auto-update**. Sem isso,
atualize com `/plugin marketplace update chief-of-staff-learning`.

### Claude (projeto do claude.ai, na nuvem)

As skills entram uma a uma, como arquivo ZIP. É preciso estar com a execução de
código ligada na sua conta.

1. Baixe os cinco arquivos de [`dist/claude-ai/`](dist/claude-ai/):
   `cos-setup-aprendizado.zip`, `cos-friccoes.zip`, `cos-governanca.zip`,
   `cos-diario.zip` e `cos-sonhar.zip`.
2. No [claude.ai](https://claude.ai), vá em **Customizar → Skills**, clique em
   **+** → **Criar skill** → **Enviar uma skill** e envie um ZIP. Repita para
   os cinco. Não descompacte os arquivos.
3. Para atualizar, apague a skill antiga e envie o ZIP novo.

Quem mantém o kit: depois de mudar uma skill, rode
`scripts/build-claude-zips.sh` e faça commit de `dist/claude-ai/`. Antes de
publicar, `scripts/build-claude-zips.sh --check` confere se os ZIPs estão em
dia e se o bloco "Onde ficam os arquivos" é igual nas quatro skills.

## Depois de instalar

Abra uma conversa com o seu Chief of Staff, na pasta da área de trabalho dele
ou **dentro do projeto** dele no claude.ai, e peça:

> Configure o aprendizado do meu Chief of Staff.

Ele vai mostrar o que encontrou, o que pretende criar e o texto que quer
acrescentar ao mandato. Só grava depois que você confirmar. No projeto do
claude.ai, se ele não conseguir gravar sozinho, entrega os arquivos marcados
como "não salvo" para você subir (apague a versão antiga antes de subir a
nova). No fim, entrega o prompt do dreaming para você agendar em **Agendado**
(ChatGPT) ou **Programado** (Claude desktop). No projeto do claude.ai sem
agendamento, rode toda sexta numa conversa nova do projeto.

## Vindo da versão 0.1

Suas fricções em `friccoes/` são preservadas: o formato e os estados são os
mesmos. Depois de atualizar o plugin, rode `cos-setup-aprendizado` uma vez para
criar `diario/` e `sonhos/` e acrescentar a seção de aprendizado ao mandato.

## Princípios

- Fricção é aprendizado, não tarefa. Registrar não autoriza corrigir.
- A governança recomenda; a pessoa decide.
- `resolvida` só com evidência contra o critério de resolução.
- O dreaming só propõe. Nada muda no contexto sem aprovação.
- Autonomia cresce por jurisprudência explícita, nunca por suposição.

Veja o [CHANGELOG](CHANGELOG.md).
