# Dotfiles (bash aliases)

Personal bash aliases and helpers. Ubuntu loads `~/.bash_aliases` from `~/.bashrc`.
This repo **is** that file, via a symlink.

Repo: https://github.com/mojtba-allam/dotfiles

## What you get

| Command | What it does |
|---|---|
| `newalias` | Edit aliases in nano, reload bash, then offer to push to GitHub (Enter = yes) |
| `pingir` | Split-tunnel test (`~/scripts/network-split-tunnel`) |
| `cls` | Clear screen |
| `up` | `apt update` / `upgrade` / cleanup |
| `myip` / `city` | Public IP / city |
| `work` | `cd` to work disk |
| … | See `bash_aliases` |

`push-aliases.sh` commits `bash_aliases` with an auto message and `git push`. Enter confirms; type `n` to skip.

## Fresh PC setup

Needs: git, GitHub SSH (or HTTPS), Ubuntu/Debian bash.

### 1. Clone to the expected path

```bash
mkdir -p ~/scripts
git clone git@github.com:mojtba-allam/dotfiles.git ~/scripts/dotfiles
chmod +x ~/scripts/dotfiles/push-aliases.sh
```

If you clone somewhere else, edit the `newalias` line in `bash_aliases` so it still calls `push-aliases.sh` in **this** clone.

### 2. Point `~/.bash_aliases` at the repo

```bash
# backup if you already have one
[ -f ~/.bash_aliases ] && [ ! -L ~/.bash_aliases ] && mv ~/.bash_aliases ~/.bash_aliases.bak

ln -sfn ~/scripts/dotfiles/bash_aliases ~/.bash_aliases
```

Do **not** copy the file. The symlink is what keeps GitHub and your shell in sync.

### 3. Confirm `~/.bashrc` loads it

Ubuntu usually already has this. If not, add it:

```bash
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi
```

Do not paste the alias list into `.bashrc`.

### 4. Reload

```bash
source ~/.bashrc
type newalias
type pingir
```

Open a new terminal if the current one still has an old `newalias` alias (`unalias newalias` first).

### 5. GitHub login (so `newalias` can push)

```bash
cd ~/scripts/dotfiles
git remote -v
gh auth login
# or: ssh-keygen + add the key at https://github.com/settings/keys
```

`git push` from this folder must work before `newalias` push will work.

## Daily use

```bash
newalias
```

1. Nano opens `~/.bash_aliases` (the git file).
2. Save and quit (`Ctrl+O`, Enter, `Ctrl+X`).
3. Bash reloads.
4. Prompt: `Commit and push aliases to GitHub? [Y/n]`
   - **Enter** or `y` → commit + push  
   - `n` → keep the local edit, do not push  

You do not write a commit message.

## Config on a new machine (paths)

Several aliases are **this PC’s paths**. After clone, edit them if needed:

- `pingir` — split-tunnel script path
- `sortdownload` / `worktime` — `~/scripts/...`
- `work` — `/media/panda/D/work`
- `freebuff` — AppImage folder
- `newalias` — `~/scripts/dotfiles/push-aliases.sh`

Username `panda` is baked into some lines. Replace with your user, or keep the same home layout (`~/scripts/...`).

## Layout

```text
~/scripts/dotfiles/
  bash_aliases      # sourced as ~/.bash_aliases
  push-aliases.sh   # commit + push after newalias
  README.md
~/.bash_aliases     # symlink → ~/scripts/dotfiles/bash_aliases
~/.bashrc           # unchanged except it sources ~/.bash_aliases
```
