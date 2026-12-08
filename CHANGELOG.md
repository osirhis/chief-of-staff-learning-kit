# Changelog

## 0.4.0 — 2026-12-08

- O kit passa a funcionar também com o Chief of Staff em **projeto do
  claude.ai** (nuvem), sem mudar as instruções do projeto. Cada skill descobre
  onde o mapa mora: na pasta local, nada muda; no projeto, o mandato é
  `parceria/mandato.md` e as pastas do kit ficam em `parceria/friccoes/`,
  `parceria/diario/` e `parceria/sonhos/`.
- Gravação no projeto segue a linha `Local do mapa:` do mandato: documentos do
  projeto ou entrega manual ("não salvo"), nunca dizendo que gravou o que não
  gravou.
- A seção `## Como a parceria aprende` ganha a linha `Pastas do kit:`, que as
  outras skills e o dreaming usam para achar os arquivos.
- `cos-setup-aprendizado` não exige mais pasta conectada; o prompt do dreaming
  não cita caminho fixo e ganha o ritual manual para o projeto do claude.ai.
- Novos ZIPs em `dist/claude-ai/` para enviar as skills no claude.ai, gerados
  por `scripts/build-claude-zips.sh`.

## 0.3.0 — 2026-10-19

- Skills renomeadas para nomes mais curtos, todos com o prefixo `cos-`:
  `cos-setup-aprendizado` (era `configurar-aprendizado`), `cos-friccoes` (era
  `registrar-friccao`), `cos-governanca` (era `governar-friccoes`),
  `cos-diario` (era `escrever-diario`) e `cos-sonhar` (era `sonhar`).
- Pastas e formatos não mudaram. Quem já usa a 0.2 só precisa atualizar o
  plugin; o mandato não muda, salvo se citar os nomes antigos das skills.

## 0.2.0 — 2026-10-19

- Novas skills: `configurar-aprendizado` (setup com confirmação), `escrever-diario`
  (diário de bordo) e `sonhar` (dreaming semanal: lembrar toda semana, esquecer
  todo mês; só propõe).
- `governar-friccoes`: decisões que criam regra de autonomia passam a ser
  registradas, com confirmação, na seção `## Jurisprudência da parceria` do
  mandato.
- `registrar-friccao`: o Chief of Staff pode registrar por iniciativa própria
  quando é corrigido ou percebe o erro, avisando em uma linha. Formato e
  estados da 0.1 mantidos.
- Suporte ao Claude Code (`.claude-plugin/`), além do Codex.

## 0.1.0 — 2026-09-08

- Piloto com `registrar-friccao` e `governar-friccoes` para Codex.
