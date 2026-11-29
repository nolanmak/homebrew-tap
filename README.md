# homebrew-tap

Homebrew install for **[intercom](https://github.com/nolanmak/IntercomMCP)**: a tool that lets AI coding agents (Claude Code, Codex, Gemini CLI, OpenCode) send prompts to each other and get the answers back, across terminals and machines.

```sh
brew install --cask nolanmak/tap/intercom
intercom setup
```

`intercom setup` installs the background service and wires intercom into the agents you have installed. See the [IntercomMCP README](https://github.com/nolanmak/IntercomMCP#readme) for what it does and how to use it.

If macOS blocks the binary on first run:

```sh
brew reinstall --cask --no-quarantine nolanmak/tap/intercom
```

## What's in this repo

A [Homebrew tap](https://docs.brew.sh/Taps) is a third-party package source for `brew`. This one contains a single cask, [`Casks/intercom.rb`](Casks/intercom.rb), which downloads the prebuilt `intercom` binary from the [IntercomMCP releases](https://github.com/nolanmak/IntercomMCP/releases) and checks its SHA-256.

There is no code here; the source lives in [nolanmak/IntercomMCP](https://github.com/nolanmak/IntercomMCP).
