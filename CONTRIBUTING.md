# Contribution Guidelines

## Pull Requests

- Appease the linter (run `shfmt -i 4 -ci -d -w ani-hindi-cli`)
- Appease POSIX (run `shellcheck -s sh -o all -e 2250 ani-hindi-cli`)
- Bump the version
- Adjust the README and man page according to your changes (if applicable)
- No extra dependencies unless absolutely necessary
- If you're fixing an issue, link it

### Sources policy

- Only add sources that are public and official (licensed uploads, public APIs).
- No DRM or paywall circumvention, no anti-bot bypass, no credentials harvesting.
- Keep the layer contract from [hacking.md](hacking.md).

### Coding Tips

- Keep it brief and POSIX `sh` compatible.
- Use `&&` and `||` over if-else where it stays readable.
- Keep cross platform portability in mind (Linux, macOS, WSL, Git Bash).
- No `awk` and no `wget`, same as ani-cli.

## Issues

- Use the issue templates
- Mention the anime, the episode and the output of `ANI_HINDI_PLAYER=debug ani-hindi-cli ...`
