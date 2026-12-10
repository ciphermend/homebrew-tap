# ciphermend's Homebrew tap

[ciphermend](https://ciphermend.com) finds the cryptography you run, shows what is at
risk, and says how to fix it.

```sh
brew install ciphermend/tap/ciphermend
```

That installs the `ciphermend` command on macOS (Apple silicon and Intel) and on Linux
(x86_64 and arm64).

```sh
ciphermend scan                    # an inventory of this machine
ciphermend license install FILE    # with a license: findings and what to do
```

Without a license ciphermend takes inventory: every certificate and key it finds, with
its algorithm, size and dates. A license adds the assessment, network targets, domains
and uploads to a dashboard.

To upgrade: `brew upgrade ciphermend`. ciphermend never checks for updates itself.

## What is here

`Formula/ciphermend.rb` is written by ciphermend's release process for each release. It
installs the release's own archive from `downloads.ciphermend.com` and checks it against
the SHA-256 in the formula, which is the one in the release's signed `SHA256SUMS`.

The first formula arrives with ciphermend's first release.

## License

ciphermend is proprietary software. Its terms are in the `LICENSE` file installed with
it; `brew info ciphermend` says where. The formula in this repository is only the
instructions Homebrew follows to install it.
