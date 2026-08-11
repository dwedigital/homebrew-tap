# dwedigital/homebrew-tap

Personal Homebrew tap for [DWE Digital](https://dwe.dev) tools.

## Saccade — the red-letter speed reader

System-wide [Spritz-style](https://saccade.dwe.dev) RSVP speed reading:
select text in any macOS app, press `⌘⌥⇧R`, and read one word at a time at a
fixed focal point. [saccade.dwe.dev](https://saccade.dwe.dev)

```sh
brew install --cask --no-quarantine dwedigital/tap/saccade
```

(`--no-quarantine` because the app is not yet notarized; without it macOS
will ask you to allow the app in System Settings → Privacy & Security.)

Then grant the Accessibility permission on first use:
System Settings → Privacy & Security → Accessibility → Saccade.

Apple Silicon only for now.
