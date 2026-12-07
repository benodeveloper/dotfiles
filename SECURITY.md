# Security Policy

## Supported versions

These dotfiles are not released in versions. Only the latest commit on `main` is
supported, so please check that a problem still exists there before reporting it.

## What counts as a security issue

Most of this repository is editor and shell configuration, but some parts run with
elevated privileges or handle credentials, so these are the most relevant:

- `scripts/make-vhost` and `scripts/vpn`, which run as root via `sudo`
- how `scripts/vpn` stores and uses the VPN credentials it downloads
- anything that could run untrusted code, write outside the expected paths or leak
  secrets from a user's machine (for example through the fish or Neovim config)

Problems in third-party plugins or tools (Neovim plugins, fisher plugins, OpenVPN,
Apache) should be reported to their own projects.

## Reporting a vulnerability

Please **do not open a public issue** for security problems. Instead, report it
privately in one of these ways:

- on GitHub, under **Security → Report a vulnerability**
  ([direct link](https://github.com/benodeveloper/dotfiles/security/advisories/new))
- by email to <listoun.developer@gmail.com>

Please include:

- the affected file or script
- what an attacker could do and under which conditions
- steps to reproduce, and your OS and tool versions

This is a personal project maintained on a best-effort basis. You will get a reply as
soon as possible, and once a fix is pushed the problem can be discussed publicly. Thank
you for reporting responsibly.
