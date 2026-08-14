# 🍺 Julien's Homebrew Tap

## What is Homebrew?

Package manager for macOS (or Linux), see more at [https://brew.sh](https://brew.sh)

## What is a Tap?

A third-party (in relation to Homebrew) repository providing installable
packages (formulae) on macOS and Linux.

See more at [https://docs.brew.sh/Taps](https://docs.brew.sh/Taps)

## How do I install packages from here?

```sh
brew install julien7518/tap/name
```

You can also add the tap to make formulae within it available in search results (`brew search` output):

```sh
brew tap julien7518/tap
```

> [!NOTE]
> To clone the tap via SSH you will need to use:
>
> ```sh
> brew tap julien7518/tap https://github.com/julien7518/homebrew-tap
> ```

While you may search across taps, it is necessary to always use fully qualified name
(incl. the `julien7518/tap/` prefix) when referring to formulae in external taps such as this one.

## What packages are available?

With the following command, you can install my packages:

```sh
# Formulae
brew install julien7518/tap/kaumite
```

Prereleases (including alphas, betas, and release candidates) are not available in this tap.

## License

See [MIT LICENSE](LICENSE)
