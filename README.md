# Feanor Labs Homebrew Tap

Homebrew formulae for [Kirinki](https://github.com/Feanor-Labs/kirinki) on macOS and Linux.

## Install

```bash
brew tap feanor-labs/tap
brew install kirinki
```

Or in one command:

```bash
brew install feanor-labs/tap/kirinki
```

This installs the portable C++20/ARM64 NEON binary (`kirinki_cli`), static and shared libraries (`libkirinki`), and C headers (`kirinki.h`, `kbin_format.h`).

## Download Weights

```bash
# Kirinki-Global (133 MB ZIP, 12 languages, Apache-2.0)
curl -L -o kirinki-global-v1.zip \
  https://huggingface.co/FeanorLabs/Kirinki-Global/resolve/main/portable/kirinki-global-v1.zip
unzip kirinki-global-v1.zip
kirinki_cli --model global --kbin kirinki-global-v1.kbin --wav sample.wav --mode clean

# Kirinki-110M v2 + Edit-14M (75.8 MB ZIP, English)
curl -L -o kirinki-110m-v2.zip \
  https://huggingface.co/FeanorLabs/Kirinki-110M/resolve/main/portable/kirinki-110m-v2-719d142a0191ac46.zip
unzip kirinki-110m-v2.zip
kirinki_cli --model 110m --kbin kirinki-110m-v2.kbin --wav sample.wav --mode clean
```
