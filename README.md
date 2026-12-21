# 🍺 Julien's Homebrew Tap

Hey there! Welcome to my personal Homebrew tap, where you can find custom formulae and casks for macOS.

## What's a Tap?

A Tap is a third-party repository for Homebrew, allowing you to install packages that aren't in the official Homebrew repository. Learn more about Taps at [https://docs.brew.sh/Taps](https://docs.brew.sh/Taps)

## How to Install Packages?

### Option 1: Install Directly

```sh
brew install julien7518/tap/kaumite
brew install --cask julien7518/tap/wallswitch
```

### Option 2: Tap First (Recommended)

Add my tap once, and my packages will appear in your `brew search` results:

```sh
brew tap julien7518/tap
```

> [!NOTE]
> If you want to clone the tap via SSH, use:
>
> ```sh
> brew tap julien7518/tap git@github.com:julien7518/homebrew-tap.git
> ```

> [!WARNING]
> Always use the fully qualified name (e.g., `julien7518/tap/kaumite`) when installing from this tap.

## Available Packages

| Package    | Type    | Description                                                                                 | Install Command                            |
| ---------- | ------- | ------------------------------------------------------------------------------------------- | ------------------------------------------ |
| kaumite    | Formula | A tool that generate commit message from Apple on-device Foundation Model                    | `brew install julien7518/tap/kaumite`       |
| wallswitch | Cask    | A macOS menu bar app that automatically switches wallpapers between Light and Dark Mode       | `brew install --cask julien7518/tap/wallswitch` |

`kaumite` is a command-line tool installed through a Formula. `wallswitch` is a macOS application (`WallSwitch.app` in `/Applications`) installed through a Cask.

> [!NOTE]
> WallSwitch requires macOS 14 Sonoma or later and is not notarized. On first launch, right-click `WallSwitch.app` in `/Applications`, choose **Open**, then confirm.

## Updating and Uninstalling

```sh
brew upgrade julien7518/tap/kaumite
brew upgrade --cask julien7518/tap/wallswitch

brew uninstall julien7518/tap/kaumite
brew uninstall --cask julien7518/tap/wallswitch
# Also remove WallSwitch preferences and copied wallpapers:
brew uninstall --zap --cask julien7518/tap/wallswitch
```

## Got Ideas or Requests?

Open an [issue](https://github.com/julien7518/homebrew-tap/issues) or a [PR](https://github.com/julien7518/homebrew-tap/pulls)!
