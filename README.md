# Homebrew tap

## Koryphos

[Koryphos](https://github.com/curedbylethe/koryphos) supervises local coding agents in cmux Nightly on macOS. Version 0.0.0 identifies the initial source snapshot. Wait for the v0.1.0 formula update for the first official release.

```sh
brew install curedbylethe/tap/koryphos
koryphos version
```

## Hypomnema

[Hypomnema](https://github.com/curedbylethe/hypomnema) archives GitHub issues, pull request discussions, and reviews in a Git branch you can read offline.

```sh
brew install curedbylethe/tap/hypomnema
git forge --version
```

The version line starts with `hypomnema git-forge`. See the [Hypomnema user guide](https://github.com/curedbylethe/hypomnema/blob/main/docs/user-guide.md) for setup and first use.

## Poros

[Poros](https://github.com/curedbylethe/poros) stages local files in a macOS drag shelf. Homebrew compiles it locally with Swift 5.9 or later and signs it ad hoc.

```sh
brew tap curedbylethe/tap
brew install curedbylethe/tap/poros
```

If Homebrew asks you to trust the formula, run `brew trust --formula curedbylethe/tap/poros`. Poros quits when Homebrew removes its running executable. Quit v1.0.0 from its menu before upgrading if it is running.

## Engentic

`engentic` installs shared skills and rules for Claude Code, Codex, and
OpenCode. It is developed in the
[upstream `curedbylethe/Engentic` repository](https://github.com/curedbylethe/Engentic).

### Install

```sh
brew install curedbylethe/tap/engentic
engentic install --dry-run
engentic install --apply
engentic doctor
```

Preview with `engentic install --dry-run` first. `--apply` installs the
managed rules and skills, and `engentic doctor` checks the installation.

To add the tap explicitly, run `brew tap curedbylethe/tap` and then
`brew install engentic`.

### Upgrade

```sh
brew upgrade engentic
engentic install --apply
engentic doctor
```

### Uninstall

```sh
engentic uninstall
brew uninstall engentic
```

`engentic uninstall` removes the managed rules and links it installed.
`brew uninstall engentic` removes the formula. To remove the tap as well,
run `brew untap curedbylethe/tap`.

### Supported platforms

Bottles are published for macOS on Apple silicon and Linux on x86-64.
Intel macOS is unsupported by Homebrew and gets no bottle. On other
platforms the formula builds `engentic` from the release source tarball
and needs the Go toolchain to build.

### Documentation

- [Upstream repository](https://github.com/curedbylethe/Engentic)
- [Getting started](https://github.com/curedbylethe/Engentic/blob/main/docs/GETTING-STARTED.md)
- [`brew help`](https://docs.brew.sh) and Homebrew's documentation
