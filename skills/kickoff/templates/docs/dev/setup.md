# Developer Setup

## Requirements

- {{Tool and version, and how to install it}}

## Secrets

Secrets live in macOS Keychain, never in the repo.

| Keychain item | Used for | How to read it |
| --- | --- | --- |
| {{name}} | {{purpose}} | `security find-generic-password -s {{name}} -w` |

## CI

{{What runs on pull requests and on pushes to main.}} The Gemini PR reviewer (`.github/workflows/gemini-pr-review.yml`) needs the repository secret `GEMINI_API_KEY`.
