# Heaven for Homebrew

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
hvn sandbox create --stop-after 1m
```

The default is Medium (4 vCPUs, 8 GiB RAM, 50 GiB disk). Choose `small` for 2 vCPUs, 4 GiB RAM and 25 GiB disk, or `large` for 8 vCPUs, 16 GiB RAM and 100 GiB disk. See [sizes and prices](https://heaven.dev/docs/spending#prices).

Billing continues after you exit the shell. Stop the sandbox in the [dashboard](https://heaven.dev/projects) or let it reach its end time, which is one minute in this example. Its files are kept.

## Advanced usage

To run virtual machines inside a sandbox, use `hvn sandbox create nested` or add `nested` after a size, as in `hvn sandbox create medium nested`. This costs the same. In this mode, Stop saves files and ends running programs. Pause is unavailable.

## Updates

```sh
brew upgrade hvn
```

See the [CLI guide](https://heaven.dev/docs/cli) and [release downloads](https://github.com/heavendotdev/homebrew-tap/releases).
