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
hvn sandbox create
```

The default size is `linux50`. To start a larger sandbox, use `hvn sandbox create --size linux100`. See [sizes and prices](https://runtime.heaven.dev/docs/spending#prices).

Billing continues after you exit the shell. Stop the sandbox in the [dashboard](https://runtime.heaven.dev/projects) or let it reach the time limit.

## Updates

```sh
brew upgrade hvn
```

See the [CLI guide](https://runtime.heaven.dev/docs/cli) and [release downloads](https://github.com/heavendotdev/homebrew-tap/releases).
