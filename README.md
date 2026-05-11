# homebrew-cast-doctor

Homebrew tap for [cast-doctor](https://github.com/ek33450505/cast-doctor) — a read-only health check for any Claude Code install.

## Install

```bash
brew tap ek33450505/cast-doctor
brew install cast-doctor
cast-doctor
```

The formula symlinks `cast-doctor` into `$(brew --prefix)/bin`, so it's on your PATH the moment install completes.

## Uninstall

```bash
brew uninstall cast-doctor
brew untap ek33450505/cast-doctor
```

## See also

- [cast-doctor](https://github.com/ek33450505/cast-doctor) — source repo
- [claude-agent-team](https://github.com/ek33450505/claude-agent-team) — full CAST framework
- [The full CAST ecosystem](https://github.com/ek33450505/claude-agent-team#the-cast-ecosystem)
