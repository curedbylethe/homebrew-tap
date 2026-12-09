# Homebrew tap for agent-kit

This tap provides the `agent-kit` formula for [Homebrew](https://brew.sh).
`agent-kit` installs shared skills and rules for Claude Code, Codex, and
OpenCode. It is developed in the
[upstream `curedbylethe/agent-kit` repository](https://github.com/curedbylethe/agent-kit).

## Install

```sh
brew install curedbylethe/tap/agent-kit
agent-kit install --dry-run
agent-kit install --apply
agent-kit doctor
```

Preview with `agent-kit install --dry-run` first. `--apply` installs the
managed rules and skills, and `agent-kit doctor` checks the installation.

To add the tap explicitly, run `brew tap curedbylethe/tap` and then
`brew install agent-kit`.

## Upgrade

```sh
brew upgrade agent-kit
agent-kit install --apply
agent-kit doctor
```

## Uninstall

```sh
agent-kit uninstall
brew uninstall agent-kit
```

`agent-kit uninstall` removes the managed rules and links it installed.
`brew uninstall agent-kit` removes the formula. To remove the tap as well,
run `brew untap curedbylethe/tap`.

## Supported platforms

Bottles are published for macOS on Apple silicon and Linux on x86-64.
Intel macOS is unsupported by Homebrew and gets no bottle. On other
platforms the formula builds `agent-kit` from the release source tarball
and needs the Go toolchain to build.

## Documentation

- [Upstream repository](https://github.com/curedbylethe/agent-kit)
- [Getting started](https://github.com/curedbylethe/agent-kit/blob/main/docs/GETTING-STARTED.md)
- [`brew help`](https://docs.brew.sh) and Homebrew's documentation
