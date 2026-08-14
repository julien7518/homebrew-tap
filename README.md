# 🍺 Julien's Homebrew Tap

Hey there! Welcome to my personal Homebrew tap, where you can find custom formulae for macOS.

## What's a Tap?

A Tap is a third-party repository for Homebrew, allowing you to install packages that aren't in the official Homebrew repository. Learn more about Taps at [https://docs.brew.sh/Taps](https://docs.brew.sh/Taps)

## How to Install Packages?

### Option 1: Install Directly

```sh
brew install julien7518/tap/name
```

### Option 2: Tap First (Recommended)

Add my tap once, and my formulae will appear in your `brew search` results:

```sh
brew tap julien7518/tap
```

> [!NOTE]
> If you want to clone the tap via SSH, use:
>
> ```sh
> brew tap julien7518/tap https://github.com/julien7518/homebrew-tap
> ```

> [!WARNING]
> Always use the fully qualified name (e.g., `julien7518/tap/kaumite`) when installing from this tap.

## Available Formulae

Here’s the only tap you can install right now:

| Formula | Description                                                                                 | Install Command                       |
| ------- | ------------------------------------------------------------------------------------------- | ------------------------------------- |
| kaumite | My first package. A tool that generate commit message from Apple on-device Foundation Model | `brew install julien7518/tap/kaumite` |

## Got Ideas or Requests?

Open an [issue](https://github.com/julien7518/homebrew-tap/issues) or a [PR](https://github.com/julien7518/homebrew-tap/pulls)!
