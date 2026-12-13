# DistroVroom

Distro Vroom is a utility to install your favourite apps, utils, programming environments in any Linux distro that you want to test-drive using a single config file in your dotfiles.

It was born from a need to switch my most frequently used apps, utils, env from Ubuntu Linux to Omarchy and then to other Arch based distros that i wanted to test-drive.

It's originally built for linux distros, but also happens to work for mac and windows.

# Config manual

Run `./distro-vroom config init-from-sample` to create `~/.config/distrovroom/config.yml` with every catalog item, or `./distro-vroom config init-from-empty` for GitHub SSH keys, GitHub CLI, and Codex. Both commands refuse to overwrite an existing file. Use `--config-file path/to/config.yml` for another location, then set `environment` to `arch`, `debian`, or `macos` for macOS-only items such as cmux.

Use `config show` to open the config in your editor (`$VISUAL` or `$EDITOR`), `config list`, `config add <category> <item>`, and `config remove <category> <item>` to manage selections. Run `catalog commands` to see commands, `status` to check installations, or `apply <category> [item]` to install selected items.

## Setup

- GitHub SSH keys

## Editors

- Zed
- Neovim
- Emacs

## Editor config and plugins

- Neovim
- Emacs

## Terminals and Terminal utils

- tmux
- ohmyzsh
- 

## Terminals and Terminal utils config

- tmux
- ohmyzsh

## Programming environments

- golang
- java
- 

## AI Agents

- Codex
- Pi

## Agent orchestration

- herdr
- cmux

## Apps - Productivity

- Todoist
- 

## CLIs - Productivity

## Apps - Programming

## CLIs - Programming

- gh

## Other config

- gitconfig

## Install with omnicli

This repo is also embedded in [omnicli_apps](https://github.com/sathish316/omnicli_apps)
as the `apps/distrovroom` submodule, with `app.yml` at the root telling omnicli how to build and run it
(it is the same file the AgentApps Launchpad reads). Through omnicli, distrovroom becomes a
subcommand, `omnicli distrovroom`, and nothing new goes on your PATH: `omnicli list` and
`omnicli --help` are where you find it again, and `omnicli show distrovroom` is where its usage is.

From this repo, `./install-omnicli-subcommand.sh` does the install for you
(`--uninstall` removes it, `--dry-run` shows what it would do). Inside
omnicli_apps it builds this checkout; in a clone of its own it needs `omnicli` on
your PATH. Or use omnicli directly:

```sh
omnicli list                   # distrovroom shows up with the other CLI apps
omnicli show distrovroom       # what it does, its usage, its repo and status
omnicli install distrovroom    # build it and add it as `omnicli distrovroom`
omnicli distrovroom --help     # run it: every omnicli app is an omnicli subcommand
omnicli uninstall distrovroom  # remove it
```

Through omnicli the command is `omnicli distrovroom ...` (the standalone command is
`distro-vroom`). `./install.sh` installs `distro-vroom` globally on your PATH, if you
want it on its own without omnicli (`./install.sh --uninstall` removes it).
