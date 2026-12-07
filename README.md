# Homebrew Tap

Install [Flint](https://github.com/ryanpcmcquen/flint),
[Scribe](https://github.com/ryanpcmcquen/scribe), and
[alleyuup](https://github.com/ryanpcmcquen/alleyuup) with Homebrew.

The Flint formula is named `flint-ai` to avoid the existing `flint` number-theory
library in Homebrew core. It still installs the `flint` binary and `flint(1)`
man page.

```sh
brew tap ryanpcmcquen/tap
brew install flint-ai
brew install scribe
brew install alleyuup
```

If Homebrew reports that the tap is untrusted, review and trust it once:

```sh
brew trust ryanpcmcquen/tap
```

Or in one command:

```sh
brew install ryanpcmcquen/tap/flint-ai
brew install ryanpcmcquen/tap/scribe
brew install ryanpcmcquen/tap/alleyuup
```

Formulas are updated automatically by a scheduled GitHub Actions workflow when a
new release is published.
