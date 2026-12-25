# CompozyOS for Homebrew

Install the [CompozyOS CLI](https://compozy.com/download) on macOS or Linux.

```sh
brew install compozy/compozy/compozy
compozy version
```

## Replace the old cask

The last `compozy` cask contains version 0.2.4. It uses a different runtime and database format.
Homebrew cannot migrate your v0.2 data. Read the [migration guide](https://github.com/compozy/compozy/blob/main/MIGRATION_GUIDE.md) before you change the installation.

1. Copy your home and workspace `.compozy` directories to a safe location.
2. Follow the v0.2 instructions in the migration guide.
3. Remove the old cask and install the formula.

```sh
brew uninstall --cask compozy
brew install compozy/compozy/compozy
compozy version
```

## Upgrade the formula

```sh
brew upgrade compozy/compozy/compozy
```

## Remove the formula

```sh
brew uninstall compozy/compozy/compozy
```
