# Homebrew tap of AIHC

This tap contains the Homebrew formula of [AIHC](https://aihc.app/).
AIHC is a Haskell compiler that AI models write.

## Install

```bash
brew install ai-haskell-compiler/tap/aihc
```

The formula installs the release binary for macOS on Apple silicon and for Linux on AMD64.

AIHC runs `clang` to compile and link.
On macOS, the Xcode Command Line Tools supply `clang`.
On Linux, install `clang`, `binutils`, and the C library headers with the package manager of your system.

## Updates

Do not edit `Formula/aihc.rb`.
The Homebrew workflow of [ai-haskell-compiler/aihc](https://github.com/ai-haskell-compiler/aihc) writes it when a release is published.
