# Heaven Runtime for Homebrew

Install the `hvn` CLI on macOS or Linux with [Homebrew](https://brew.sh).

```sh
brew install heavendotdev/tap/hvn
```

Sign in and approve the code in your browser. If you have multiple projects, choose one with `hvn project use`.

```sh
hvn auth login
```

Start a Linux sandbox and open a shell.

```sh
hvn sandbox create small
```

Small is the default. Choose `medium` or `large` for more CPU, memory and disk. See [sizes and prices](https://runtime.heaven.dev/docs/spending#prices).

Billing continues after you exit the shell. Stop the sandbox in the [dashboard](https://runtime.heaven.dev/projects) or let it reach the time limit.

## Advanced usage

To run virtual machines inside a sandbox, use `hvn sandbox create nested` or add `nested` after a size, as in `hvn sandbox create medium nested`. This costs the same. In this mode, Stop saves files and ends running programs. Pause is unavailable.

## Updates

```sh
brew upgrade hvn
```

See the [CLI guide](https://runtime.heaven.dev/docs/cli) and [release downloads](https://github.com/heavendotdev/homebrew-tap/releases).
