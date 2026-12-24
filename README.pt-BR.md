# Prompt Context Architect (PCA): melhores pedidos e handoff

**Melhora pedidos, gera passagem de conversa e guarda preferências.**

[![verificar](https://github.com/felipeleaos/pca-prompt-context-architect/actions/workflows/verificar.yml/badge.svg)](https://github.com/felipeleaos/pca-prompt-context-architect/actions/workflows/verificar.yml) [![release](https://img.shields.io/github/v/release/felipeleaos/pca-prompt-context-architect)](https://github.com/felipeleaos/pca-prompt-context-architect/releases) [![license](https://img.shields.io/badge/license-MIT-green)](LICENSE)

> **Versão 0.0.1, sempre em construção.** Segue mudando e melhorando; sugestões são bem-vindas.

[English](README.md)

**Para quem:** Quem usa o Claude em projetos longos.

## Instalar

**Dentro do Claude Code**, copie uma linha de cada vez:

```
/plugin marketplace add felipeleaos/pca-prompt-context-architect
```

```
/plugin install pca@pca-prompt-context-architect
```

Outros sistemas: [INSTALAR.md](INSTALAR.md).

## Só peça para a sua IA

```
Instale o plugin pca de https://github.com/felipeleaos/pca-prompt-context-architect e me diga se precisa de mais alguma coisa.
```

Depois é só pedir o que você quer. Se faltar algum programa, a IA diz o que vai instalar e espera o seu ok.

## O que faz

- Reescreve um rascunho em pedido bem estruturado (comece com >>)
- Gera um resumo para continuar em outra conversa
- Define como lembrar e esquecer informações

## Como pedir

- ">> quero um plano de estudos"
- "Faz o handoff dessa conversa"

## Precisa de

Os hooks são PowerShell (Windows) e só funcionam no Claude Code.

## Limites

O hook de backup copia a conversa para uma pasta local. Hooks não testados nesta cópia.

## Detalhes

Melhora um rascunho de prompt (comece a mensagem com `>>`), gera handoff para continuar em outra conversa e aplica as suas regras de formato.

- Edite `skills/perfil/references/perfil-canonico.md` com as suas preferências.
- Os hooks usam PowerShell (Windows). No chat, só as skills funcionam.
- Antes de compactar a conversa, uma cópia da transcrição é salva em `~/.claude/backups`, ou em `$SKILLS_DADOS/backups` se a variável existir.
- Um `HANDOFF.md` da pasta do projeto só é carregado se `COPILOTO_HANDOFF=1`. Ligue apenas em projetos seus.

## Skills: use todas ou só uma

O plugin traz todas. Para instalar **só uma** (no Claude Code, Codex, Cursor e outros):

```
npx skills add felipeleaos/pca-prompt-context-architect --skill aprimorar-prompt
```

No app do Claude, baixe o .zip da skill em [releases](https://github.com/felipeleaos/pca-prompt-context-architect/releases). Uma skill avulsa vem sem os hooks do plugin.

| Skill | O que faz | Funciona sozinha |
|---|---|---|
| `aprimorar-prompt` | Reescreve um pedido em formato claro | sim |
| `handoff` | Resumo para continuar em outra conversa | sim |
| `memoria-governanca` | Regras do que lembrar e esquecer | sim |
| `perfil` | Suas preferências de escrita | sim |

## O que vem de terceiros e o que roda sozinho

Nada de terceiros é copiado nem instalado.

**Roda sem você pedir** (no Claude Code, ao instalar o plugin):

- `pca` (hooks em PowerShell, só Windows): ao abrir a sessão lê o seu perfil; a cada mensagem procura o prefixo `>>`; **antes de compactar, copia a conversa para uma pasta local** (`.claude\backups` ou a de `SKILLS_DADOS`). Nada é enviado para fora por eles.

`npx skills add` copia só as skills, sem hooks nem servidores.

## Estrutura

```
skills/    as skills, uma pasta cada
hooks/     o que roda sozinho
tools/     verificações do repositório
```

Se ajudou, uma estrela ajuda outras pessoas a encontrar.
