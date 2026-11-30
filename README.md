# homebrew-tap
Welcome to my tap!

# something-daemon

Homebrew formulae for the [something](https://github.com/StoyanMalinin/something) daemon used for the Raycast extension. *TODO: add link once it's published*

```sh
brew tap StoyanMalinin/tap
brew install something-daemon
brew services start something-daemon   # optional: run at login
```

To build the latest source instead of the prebuilt binary (needs `zig`, installed automatically):

```sh
brew install --HEAD StoyanMalinin/tap/something-daemon
```

macOS only (Apple silicon and Intel).

## Security
*TODO: Add link for the security section of the main repo*