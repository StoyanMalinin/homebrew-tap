# homebrew-tap
Welcome to my tap!

# something-daemon

Homebrew formulae for the [something](https://github.com/StoyanMalinin/something) daemon used for the Raycast extension. *TODO: add link once it's published*

```sh
brew tap StoyanMalinin/tap
brew install something-daemon
```

To build the latest source instead of the prebuilt binary (needs `zig`, installed automatically):

```sh
brew install --HEAD StoyanMalinin/tap/something-daemon
```

macOS only (Apple silicon and Intel).

## Configuring access
Either start the daemon **preferably** with `brew services start something-daemon` or with `something-daemon &`. The former makes the app run on startup.

Allow access in all dialogs (if you want these folders indexed) and optionally navigate to **System settings > Privacy & Security > Full Disk Access > something-daemon**.

## Security
*TODO: Add link for the security section of the main repo*