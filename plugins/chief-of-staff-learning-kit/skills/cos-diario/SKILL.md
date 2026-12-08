---
name: cos-diario
description: Escreve o diário de bordo de uma sessão de trabalho com o Chief of Staff — o que foi produzido, decidido, mudado e aprendido — para alimentar o dreaming semanal. Use quando a pessoa pedir o diário ou para fechar a sessão, e ofereça ao fim de uma sessão com produção significativa.
---

# Escrever o diário de bordo

O diário é a memória das sessões. Sem ele, o dreaming semanal só enxerga as
fontes externas e perde o que foi decidido e aprendido nas conversas.

## Onde ficam os arquivos

O Chief of Staff pode morar em dois lugares, e esta skill funciona nos dois:

- **Pasta local** (ChatGPT/Codex, Claude Code ou app desktop com pasta
  conectada): a área de trabalho tem `AGENTS.md` ou `CLAUDE.md`, o mandato
  (`mandato.md`, ou dentro do `AGENTS.md`/`CLAUDE.md`) e as pastas do kit na
  raiz: `friccoes/`, `diario/` e `sonhos/`.
- **Projeto do claude.ai**: o mapa mora nos documentos do projeto, o mandato é
  `parceria/mandato.md` e as pastas do kit ficam dentro de `parceria/`:
  `parceria/friccoes/`, `parceria/diario/` e `parceria/sonhos/`. Use sempre o
  caminho completo e não crie pastas fora de `parceria/`.

Se o mandato tiver a linha `Pastas do kit:`, ela vale sobre as regras acima.
Se a conversa não estiver nem numa pasta nem num projeto com o mapa, não grave
em lugar nenhum: peça para a pessoa abrir a conversa no projeto ou na pasta do
Chief of Staff.
Neste texto, `friccoes/`, `diario/` e `sonhos/` significam a pasta
correspondente do ambiente.

**Como gravar.** Na pasta local, grave os arquivos normalmente. No projeto,
siga a linha `Local do mapa:` do mandato. Com `documentos do projeto`, crie ou
edite o documento diretamente, com o caminho completo. Com `entrega manual`, ou
se a gravação falhar, escreva "não salvo: crie (ou substitua) o arquivo X por
este conteúdo" e entregue cada arquivo inteiro, todos juntos no fim da
resposta; lembre que a versão antiga deve ser apagada antes de subir a nova.
**Nunca diga que gravou o que não gravou.**

## Quando escrever

- Quando a pessoa pedir ("escreve o diário", "fecha o diário", "/diário").
- Ao fim de uma sessão com produção significativa (um entregável, uma decisão,
  uma mudança no sistema do Chief of Staff), ofereça em uma linha. Não escreva
  diário de conversa rápida.

## Onde

Um arquivo por entrada em `diario/AAAA-MM-DD-descricao-curta.md`, na pasta do
ambiente (veja "Onde ficam os arquivos"). Se `diario/` não existir, crie (ou
sugira rodar `cos-setup-aprendizado`). Mais de uma entrada no mesmo dia é normal.

Não edite entradas de sessões anteriores. Uma correção vira entrada nova que
aponta para a anterior.

## Formato

Use as seções que fizerem sentido; **Progresso** é obrigatória.

```markdown
# AAAA-MM-DD — <assunto da sessão>

## Progresso
- O que foi produzido ou mudou, e por que importa.
- Estado: rascunho, entregue, publicado, aguardando.

## Decisões e contexto
- O que a pessoa decidiu e por quê. Distinguir proposta de aprovação.

## Mudanças no mapa
- Arquivos do Chief of Staff criados ou atualizados (ou entregues para subir).

## Fricções
- Links para fricções registradas ou atualizadas na sessão.

## Lacunas de contexto
- Conhecimento sem casa: fato ou decisão que só existe na conversa.
- Processo improvisado que vai se repetir: candidato a skill ou rotina.
- Estrutura que atrapalhou: pasta, arquivo ou regra que faltou.
  Para cada uma: o que foi descoberto e onde deveria morar.

## Referências
- Documentos, tarefas, mensagens, reuniões. Só o que existe.

## Pendências
- O que ficou aberto e quem destrava.
```

## Regras

- Separe fato, interpretação e proposta. O diário não torna nada verdade nem
  regra aprovada.
- Não invente evidência, horário ou identificador.
- Respeite o que o mandato diz sobre informação sensível.
- Se a sessão revelou uma fricção ainda não registrada, registre-a com
  `cos-friccoes` e coloque o link no diário.
- O diário não substitui atualizar pessoas, objetivos e projetos durante a
  conversa, quando o mandato pede isso.

## Ao concluir

Informe em uma linha o caminho do arquivo criado, ou entregue o arquivo
inteiro se a gravação for manual.
