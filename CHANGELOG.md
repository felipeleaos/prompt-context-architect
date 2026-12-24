# Notas de versão

## 0.0.1 (24/12/2026)

> **Versão 0.0.1, sempre em construção.** Segue mudando e melhorando; sugestões são bem-vindas.

Primeira publicação de Prompt Context Architect (PCA).

- O HANDOFF.md da pasta só é lido se você ligar.

Skills próprias tratam conteúdo externo como dado. Sem dados pessoais, de candidatos ou de clientes.

### Instalar

No Claude Code, uma linha de cada vez:

```
/plugin marketplace add felipeleaos/pca-prompt-context-architect
```

```
/plugin install pca@pca-prompt-context-architect
```

### Todas as skills ou só uma

O plugin traz 4 skills: `aprimorar-prompt`, `handoff`, `memoria-governanca`, `perfil`.
Para instalar só uma: `npx skills add felipeleaos/pca-prompt-context-architect --skill aprimorar-prompt`, ou baixe o .zip dela nos arquivos desta versão.
Uma skill avulsa vem sem os hooks do plugin.
