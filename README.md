# ctrl-undo ⌨️

**Never lose a command to Ctrl+C again.**

A tiny shell plugin that saves your terminal input when you hit `Ctrl+C`, then lets you restore it with `Ctrl+Y`.

<!-- TODO: Add demo GIF here -->
<!-- ![ctrl-undo demo](./demo.gif) -->

## The Problem

You're 90 characters into a complex command. You hit `Ctrl+C` by accident. It's gone. You stare at the blank prompt. You start typing it again from memory.

**ctrl-undo fixes this.** Your cancelled command is saved automatically. Hit `Ctrl+Y` to bring it back.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/apollostreetcompany/ctrl-undo/main/install.sh | bash
```

Then restart your shell. That's it.

## Manual Install

### Zsh

Add to your `~/.zshrc`:

```bash
source /path/to/ctrl-undo.zsh
```

### Bash

Add to your `~/.bashrc`:

```bash
source /path/to/ctrl-undo.bash
```

## Usage

1. Type a command (or paste one from ChatGPT/Claude/Copilot)
2. Hit `Ctrl+C` — the command is saved
3. Hit `Ctrl+Y` — the command is restored, cursor position and all

Works with any length command. No dependencies. No config.

## How It Works

**Zsh**: Registers a ZLE widget on `Ctrl+C` that captures `$BUFFER` and `$CURSOR` before clearing. `Ctrl+Y` restores both.

**Bash**: Uses `bind -x` to capture `$READLINE_LINE` and `$READLINE_POINT` on `Ctrl+C`. `Ctrl+Y` puts them back.

Total: ~15 lines per shell. No background processes. No temp files.

## Why

If you use AI coding assistants, you copy-paste long commands constantly. One wrong `Ctrl+C` and it's gone. This plugin makes that a non-problem.

## Uninstall

Remove the `source` line from your shell RC file and delete the install directory:

```bash
rm -rf "${XDG_DATA_HOME:-$HOME/.local/share}/ctrl-undo"
```

## License

MIT — [Apollo Street Company](https://github.com/apollostreetcompany)
