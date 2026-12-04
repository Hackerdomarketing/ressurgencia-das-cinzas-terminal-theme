<div align="center">

<a name="english"></a>

<img src="docs/banner-en.jpg" alt="A phoenix of fire bursts out of a dark terminal window with a red cursor, shattering its glass, wings spread across the banner. Text: Ressurgência das Cinzas. The terminal for people who build with AI agents." width="100%">

# Ressurgência das Cinzas

**The terminal for people who spend the day building with Claude Code, Codex and other AI agents.**

[![License: CC BY 4.0](https://img.shields.io/badge/theme%20license-CC%20BY%204.0-cc1111)](LICENSE)
[![Font: Fira Code (OFL)](https://img.shields.io/badge/font-Fira%20Code%20(OFL)-ff6a00)](fonts/FiraCode/OFL.txt)
[![Terminals: 7](https://img.shields.io/badge/terminals-7-cc6633)](#supported-terminals-and-agents)
[![Agents: Claude Code · Codex](https://img.shields.io/badge/agents-Claude%20Code%20%C2%B7%20Codex-5c160e)](#supported-terminals-and-agents)

[Leia em português (Brasil)](#pt-br)

</div>

Your agent works for hours inside your terminal. **Every default terminal is ash-gray. Yours rises:** near-black ash, warm beige text you can read from across the room, ember and crimson highlights, a red cursor that never goes out, a glass background with blur and the Fira Code font. Your messages to the agent sit on a brick-red band, so you never lose them in the conversation. All with one command.

```bash
curl -fsSL https://raw.githubusercontent.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme/main/install.sh | bash
```

<img src="docs/sameness-en.jpg" alt="Illustration. Headline: What does your terminal say about you? Before: seen from the ceiling, a huge hackathon hall with a sea of identical gray laptops; a developer carefully sticks masking tape that says MINE on his laptop lid. Caption: Your “custom” terminal. After: the same sea of gray screens, except his, glowing with the ember theme, while the people around lean in to look and he leans back, relaxed. Caption: No one mistakes yours. 16 colors, one identity, 7 terminals, 1 command." width="100%">

<sub>Illustration created for this page.</sub>

<img src="docs/readability-en.jpg" alt="Illustration. Headline: How long can your eyes keep up with your agent? Before: at 2 a.m. a developer wears sunglasses indoors, nose close to a blinding white terminal, eye drops and cold coffee on the desk. Caption: You “read” everything it writes. After: same room, same 2 a.m., he leans back with a hot coffee, sunglasses folded and unused, reading a dark ember terminal. Caption: Reads it all. Even at 2 a.m. 10.2:1 text contrast, the strictest level (AAA) asks for 7:1." width="100%">

<sub>Illustration created for this page. 10.2:1 is measured with the WCAG formula against the `#0a0a0a` background (see <a href="#the-palette">The palette</a>).</sub>

| | Factory default | Ressurgência das Cinzas |
|---|:---:|:---:|
| 16 colors designed as one identity (ash, ember, crimson) | ❌ | ✅ |
| Main text contrast at the WCAG AAA level (7:1 or more) | depends on the profile | ✅ 10.2:1 |
| Your messages highlighted in Claude Code | ❌ | ✅ |
| Codex without pink and teal highlights | ❌ | ✅ |
| Glass background with blur | ❌ | ✅ |
| Fira Code font included and installed | ❌ | ✅ |
| Terminals covered by the same look | 1 | 7 |

## See it for real

Nothing staged. The same agent request, the same window, captured on macOS Terminal. Left: the factory Basic profile. Right: Ressurgência das Cinzas, with its glass background over the default macOS wallpaper (Tahoe).

<img src="docs/real-comparison-en.jpg" alt="Real screenshots of the same Claude Code request on macOS Terminal. Left: factory Basic profile in light mode, where removed lines and secondary text are pale gray on white and nearly invisible. Right: Ressurgência das Cinzas with a translucent dark background, the user's message on a brick-red band, removed lines on dark red and every line readable." width="100%">

The same diff, up close:

<img src="docs/zoom-detail-en.jpg" alt="Zoomed real capture of the same four-line diff. Factory default: removed lines almost disappear in light gray on white, with neon cyan, yellow and magenta. Ressurgência das Cinzas: removed lines on dark red bands, added lines on dark gray, crimson and ember highlights, all readable." width="100%">

<sub>Real screenshots, cropped. The title bar and the status line were removed.</sub>

## Install

### Option 1: one command (macOS and Linux)

```bash
curl -fsSL https://raw.githubusercontent.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme/main/install.sh | bash
```

What you will see (only the lines for what you have installed):

```text
  Ressurgência das Cinzas

  ✓ Fira Code font installed in /Users/you/Library/Fonts
  ✓ macOS Terminal: theme imported and set as default
  ✓ Ghostty / cmux: theme active (old config backed up next to it). Reopen the app or reload its config
  ✓ Orca: theme ready. In Orca open Settings > Terminal > Import from Warp and import it
  ✓ Claude Code: theme active (settings backed up). Restart Claude Code to see it
  ✓ Codex: theme active (config backed up). Restart Codex to see it

  Done. Open a new terminal window to see it.
```

Open a new window and the theme is there. Every config file the installer changes is backed up next to the original first.

### Option 2: ask your AI agent

Paste this into Claude Code, Codex or any agent with terminal access:

```text
Install the terminal theme from https://github.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme following its AGENTS.md
```

The repository ships an [`AGENTS.md`](AGENTS.md) (also read as `CLAUDE.md`) that tells the agent exactly what to run.

### Option 3: double-click (no terminal needed)

1. Click the green **Code** button on this page, then **Download ZIP**, and open the ZIP.
2. Double-click **`Install.command`**.
3. If macOS says it can't verify the developer, open **System Settings > Privacy & Security**, scroll down and click **Open Anyway**.

<details>
<summary>Installer options</summary>

| Option | What it does |
|---|---|
| `--keep-default` | Imports the macOS Terminal profile without making it the default |
| `--no-font` | Skips the Fira Code font |

```bash
curl -fsSL https://raw.githubusercontent.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme/main/install.sh | bash -s -- --keep-default
```

</details>

## Supported terminals and agents

| App | What the installer does | File |
|---|---|---|
| **macOS Terminal** | Imports the profile (colors, Fira Code 14, 80% opacity, blur) and makes it the default | [`themes/terminal-app/`](themes/terminal-app/) |
| **Ghostty** | Copies the theme (colors, 80% opacity, blur) and sets `theme = ressurgencia-das-cinzas` | [`themes/ghostty/`](themes/ghostty/) |
| **cmux** | Same as Ghostty: cmux reads the Ghostty config | [`themes/ghostty/`](themes/ghostty/) |
| **Warp** | Copies the theme to `~/.warp/themes`. Pick it in Settings > Appearance > Themes | [`themes/warp/`](themes/warp/) |
| **Orca** | Leaves the theme where Orca looks. In Orca: Settings > Terminal > **Import from Warp** | [`themes/warp/`](themes/warp/) |
| **iTerm2** | Imports the color preset. Pick it in Settings > Profiles > Colors > Color Presets | [`themes/iterm2/`](themes/iterm2/) |
| **VS Code terminal** | Not automatic. Paste the snippet into your `settings.json` | [`themes/vscode/`](themes/vscode/) |
| **Claude Code** | Adds the theme (your messages on brick red, Claude in gold, red and green diff bands) and turns it on | [`themes/claude-code/`](themes/claude-code/) |
| **Codex** | Adds a matching syntax theme (no more pink and teal) and turns it on | [`themes/codex/`](themes/codex/) |

Prefer a solid background? Delete the two `background-` lines at the end of the Ghostty theme, or set Opacity to 100% in macOS Terminal > Settings > Profiles > Window.

## The palette

Contrast measured against the `#0a0a0a` background with the WCAG formula (7:1 is the strictest AAA level for text).

| Role | Color | Contrast |
|---|---|---:|
| Main text | `#c8b8a8` | 10.2:1 |
| Bright text | `#e8d8c8` | 14.2:1 |
| Cursor | `#ff3333` | 5.4:1 |
| Ember orange (bright yellow) | `#ff6a00` | 6.9:1 |
| Burnt copper (bright green) | `#cc6633` | 5.2:1 |
| Crimson (bright red) | `#ff2222` | 5.2:1 |
| Selection | `#991133` background, `#e8d8c8` text | 6.1:1 |
| Your messages in Claude Code | `#5c160e` band | — |

All 16 colors are in [`themes/ghostty/ressurgencia-das-cinzas`](themes/ghostty/ressurgencia-das-cinzas).

## What's in the repository

```text
install.sh          one-command installer (macOS and Linux)
Install.command     double-click installer for macOS
AGENTS.md           instructions for AI agents (CLAUDE.md points here)
themes/             the theme for each terminal and agent
fonts/FiraCode/     Fira Code font files and their license
docs/               images used on this page
```

Installing creates only: the font files in your font folder, the profile inside macOS Terminal, the theme file in each app's theme folder and, when a config file is changed, a backup next to it named `…backup-before-ressurgencia-<date>`.

## Going back

- **macOS Terminal:** Settings > Profiles, pick your old profile and click **Default**.
- **Ghostty / cmux:** restore the `config.backup-before-ressurgencia-…` file, or change the `theme =` line.
- **Claude Code and Codex:** type `/theme` and pick another one, or restore the backup file.
- **Warp, Orca, iTerm2:** pick another theme in their settings.

## Author and license

Created by **[Hacker do Marketing](https://github.com/Hackerdomarketing)**.

The theme (colors and profiles) is licensed under [Creative Commons Attribution 4.0 (CC BY 4.0)](LICENSE): use it, change it and share it, as long as you credit Hacker do Marketing. The bundled [Fira Code](https://github.com/tonsky/FiraCode) font is by The Fira Code Project Authors and keeps its own [SIL Open Font License 1.1](fonts/FiraCode/OFL.txt).

If your terminal rose from the ashes, leave a ⭐ so more people find it.

---

<a name="pt-br"></a>

<div align="center">

<img src="docs/banner-pt.jpg" alt="Uma fênix de fogo explode de dentro de uma janela de terminal escura com cursor vermelho, estilhaçando o vidro, de asas abertas por toda a capa. Texto: Ressurgência das Cinzas. O terminal de quem constrói com agentes de IA." width="100%">

# Ressurgência das Cinzas

**O terminal de quem passa o dia construindo com Claude Code, Codex e outros agentes de IA.**

[![Licença: CC BY 4.0](https://img.shields.io/badge/licen%C3%A7a%20do%20tema-CC%20BY%204.0-cc1111)](LICENSE)
[![Fonte: Fira Code (OFL)](https://img.shields.io/badge/fonte-Fira%20Code%20(OFL)-ff6a00)](fonts/FiraCode/OFL.txt)
[![Terminais: 7](https://img.shields.io/badge/terminais-7-cc6633)](#terminais-e-agentes-compatíveis)
[![Agentes: Claude Code · Codex](https://img.shields.io/badge/agentes-Claude%20Code%20%C2%B7%20Codex-5c160e)](#terminais-e-agentes-compatíveis)

[Read in English](#english)

</div>

O seu agente trabalha horas dentro do seu terminal. **Todo terminal de fábrica é cinza. O seu ressurge:** fundo de cinza quase preta, texto bege que se lê de longe, brasa e carmim nos destaques, um cursor vermelho que não apaga, fundo de vidro com desfoque e a fonte Fira Code. As suas mensagens para o agente ficam numa faixa vermelho-tijolo, e você nunca mais se perde na conversa. Tudo com um comando.

```bash
curl -fsSL https://raw.githubusercontent.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme/main/install.sh | bash
```

<img src="docs/sameness-pt.jpg" alt="Ilustração. Título: O que o seu terminal diz sobre você? Antes: visto do teto, um salão de hackathon enorme com um mar de notebooks cinza iguais; um desenvolvedor cola com cuidado uma fita crepe escrita MEU na tampa do notebook. Legenda: O seu terminal “personalizado”. Depois: o mesmo mar de telas cinza, menos a dele, que brilha com o tema cor de brasa, enquanto as pessoas em volta se debruçam para olhar e ele se recosta, tranquilo. Legenda: Ninguém confunde o seu. 16 cores, uma identidade, 7 terminais, 1 comando." width="100%">

<sub>Ilustração criada para esta página.</sub>

<img src="docs/readability-pt.jpg" alt="Ilustração. Título: Quanto tempo seus olhos aguentam o seu agente? Antes: às 2 da manhã, um desenvolvedor de óculos escuros dentro de casa, com o nariz colado num terminal branco ofuscante, colírio e café frio na mesa. Legenda: Você “lê” tudo o que ele escreve. Depois: o mesmo quarto, as mesmas 2 da manhã, ele recostado com um café quente, os óculos escuros dobrados e sem uso, lendo um terminal escuro cor de brasa. Legenda: Lê tudo. Até às 2 da manhã. Contraste do texto 10,2:1, o nível mais exigente (AAA) pede 7:1." width="100%">

<sub>Ilustração criada para esta página. O 10,2:1 é medido pela fórmula da WCAG contra o fundo `#0a0a0a` (veja <a href="#a-paleta">A paleta</a>).</sub>

| | De fábrica | Ressurgência das Cinzas |
|---|:---:|:---:|
| 16 cores desenhadas como uma identidade só (cinza, brasa, carmim) | ❌ | ✅ |
| Contraste do texto principal no nível AAA da WCAG (7:1 ou mais) | depende do perfil | ✅ 10,2:1 |
| Suas mensagens destacadas no Claude Code | ❌ | ✅ |
| Codex sem os destaques rosa e verde-água | ❌ | ✅ |
| Fundo de vidro com desfoque | ❌ | ✅ |
| Fonte Fira Code incluída e instalada | ❌ | ✅ |
| Terminais com o mesmo visual | 1 | 7 |

## Veja de verdade

Nada encenado. O mesmo pedido ao agente, a mesma janela, capturados no Terminal do Mac. À esquerda, o perfil Básico de fábrica. À direita, o Ressurgência das Cinzas, com o fundo de vidro sobre o papel de parede padrão do macOS (Tahoe).

<img src="docs/real-comparison-pt.jpg" alt="Capturas reais do mesmo pedido ao Claude Code no Terminal do Mac. À esquerda, o perfil Básico de fábrica no modo claro, onde as linhas removidas e o texto secundário ficam cinza-claro sobre branco e quase somem. À direita, o Ressurgência das Cinzas com fundo escuro translúcido, a mensagem do usuário numa faixa vermelho-tijolo, as linhas removidas em vermelho-escuro e todas as linhas legíveis." width="100%">

A mesma alteração, de perto:

<img src="docs/zoom-detail-pt.jpg" alt="Captura real ampliada da mesma alteração de quatro linhas. De fábrica: as linhas removidas quase somem em cinza-claro sobre branco, com ciano, amarelo e magenta neon. Ressurgência das Cinzas: linhas removidas em faixas vermelho-escuras, linhas adicionadas em cinza-escuro, destaques em carmim e brasa, tudo legível." width="100%">

<sub>Capturas reais, recortadas. A barra de título e a linha de status foram removidas.</sub>

## Instalação

### Opção 1: um comando (macOS e Linux)

```bash
curl -fsSL https://raw.githubusercontent.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme/main/install.sh | bash
```

O que vai aparecer (só as linhas do que você tem instalado):

```text
  Ressurgência das Cinzas

  ✓ Fira Code font installed in /Users/voce/Library/Fonts
  ✓ macOS Terminal: theme imported and set as default
  ✓ Ghostty / cmux: theme active (old config backed up next to it). Reopen the app or reload its config
  ✓ Orca: theme ready. In Orca open Settings > Terminal > Import from Warp and import it
  ✓ Claude Code: theme active (settings backed up). Restart Claude Code to see it
  ✓ Codex: theme active (config backed up). Restart Codex to see it

  Done. Open a new terminal window to see it.
```

Abra uma janela nova e o tema estará lá. Todo arquivo de configuração que o instalador muda ganha antes uma cópia de segurança ao lado do original.

### Opção 2: peça ao seu agente de IA

Cole isto no Claude Code, no Codex ou em qualquer agente com acesso ao terminal:

```text
Instale o tema de terminal de https://github.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme seguindo o AGENTS.md dele
```

O repositório traz um [`AGENTS.md`](AGENTS.md) (lido também como `CLAUDE.md`) que diz ao agente exatamente o que rodar.

### Opção 3: dois cliques (sem usar o terminal)

1. Clique no botão verde **Code** desta página, depois em **Download ZIP**, e abra o ZIP.
2. Dê dois cliques em **`Install.command`**.
3. Se o Mac disser que não consegue verificar o desenvolvedor, abra **Ajustes do Sistema > Privacidade e Segurança**, role até o fim e clique em **Abrir Mesmo Assim**.

<details>
<summary>Opções do instalador</summary>

| Opção | O que faz |
|---|---|
| `--keep-default` | Importa o perfil no Terminal do Mac sem torná-lo o padrão |
| `--no-font` | Não instala a fonte Fira Code |

```bash
curl -fsSL https://raw.githubusercontent.com/Hackerdomarketing/ressurgencia-das-cinzas-terminal-theme/main/install.sh | bash -s -- --keep-default
```

</details>

## Terminais e agentes compatíveis

| App | O que o instalador faz | Arquivo |
|---|---|---|
| **Terminal do Mac** | Importa o perfil (cores, Fira Code 14, 80% de opacidade, desfoque) e o torna padrão | [`themes/terminal-app/`](themes/terminal-app/) |
| **Ghostty** | Copia o tema (cores, 80% de opacidade, desfoque) e ativa `theme = ressurgencia-das-cinzas` | [`themes/ghostty/`](themes/ghostty/) |
| **cmux** | O mesmo do Ghostty: o cmux lê a configuração do Ghostty | [`themes/ghostty/`](themes/ghostty/) |
| **Warp** | Copia o tema para `~/.warp/themes`. Escolha em Settings > Appearance > Themes | [`themes/warp/`](themes/warp/) |
| **Orca** | Deixa o tema onde o Orca procura. No Orca: Ajustes > Terminal > **Importar do Warp** | [`themes/warp/`](themes/warp/) |
| **iTerm2** | Importa as cores. Escolha em Settings > Profiles > Colors > Color Presets | [`themes/iterm2/`](themes/iterm2/) |
| **Terminal do VS Code** | Não é automático. Cole o trecho no seu `settings.json` | [`themes/vscode/`](themes/vscode/) |
| **Claude Code** | Adiciona o tema (suas mensagens em vermelho-tijolo, o Claude em dourado, faixas vermelha e verde nas alterações) e o liga | [`themes/claude-code/`](themes/claude-code/) |
| **Codex** | Adiciona um tema de cores combinando (sem rosa e verde-água) e o liga | [`themes/codex/`](themes/codex/) |

Prefere fundo sólido? Apague as duas linhas `background-` do fim do tema do Ghostty, ou ponha a Opacidade em 100% em Terminal do Mac > Ajustes > Perfis > Janela.

## A paleta

Contraste medido contra o fundo `#0a0a0a` pela fórmula da WCAG (7:1 é o nível AAA, o mais exigente para texto).

| Papel | Cor | Contraste |
|---|---|---:|
| Texto principal | `#c8b8a8` | 10,2:1 |
| Texto em destaque | `#e8d8c8` | 14,2:1 |
| Cursor | `#ff3333` | 5,4:1 |
| Laranja de brasa (amarelo claro) | `#ff6a00` | 6,9:1 |
| Cobre queimado (verde claro) | `#cc6633` | 5,2:1 |
| Carmim (vermelho claro) | `#ff2222` | 5,2:1 |
| Seleção | fundo `#991133`, texto `#e8d8c8` | 6,1:1 |
| Suas mensagens no Claude Code | faixa `#5c160e` | — |

As 16 cores estão em [`themes/ghostty/ressurgencia-das-cinzas`](themes/ghostty/ressurgencia-das-cinzas).

## O que vem no repositório

```text
install.sh          instalador de um comando (macOS e Linux)
Install.command     instalador de dois cliques para Mac
AGENTS.md           instruções para agentes de IA (CLAUDE.md aponta para ele)
themes/             o tema para cada terminal e agente
fonts/FiraCode/     os arquivos da fonte Fira Code e a licença dela
docs/               imagens usadas nesta página
```

A instalação cria apenas: os arquivos da fonte na sua pasta de fontes, o perfil dentro do Terminal do Mac, o arquivo do tema na pasta de temas de cada app e, quando um arquivo de configuração é alterado, uma cópia ao lado dele chamada `…backup-before-ressurgencia-<data>`.

## Como voltar atrás

- **Terminal do Mac:** Ajustes > Perfis, escolha o perfil antigo e clique em **Padrão**.
- **Ghostty / cmux:** restaure o arquivo `config.backup-before-ressurgencia-…` ou troque a linha `theme =`.
- **Claude Code e Codex:** digite `/theme` e escolha outro, ou restaure a cópia de segurança.
- **Warp, Orca, iTerm2:** escolha outro tema nos ajustes de cada um.

## Autoria e licença

Criado por **[Hacker do Marketing](https://github.com/Hackerdomarketing)**.

O tema (cores e perfis) está sob a licença [Creative Commons Atribuição 4.0 (CC BY 4.0)](LICENSE): use, modifique e compartilhe, desde que dê o crédito ao Hacker do Marketing. A fonte [Fira Code](https://github.com/tonsky/FiraCode) que vem junto é dos autores do The Fira Code Project e mantém a própria [SIL Open Font License 1.1](fonts/FiraCode/OFL.txt).

Se o seu terminal ressurgiu, deixe uma ⭐ para mais gente encontrar.
