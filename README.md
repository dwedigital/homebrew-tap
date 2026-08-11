# dwedigital/homebrew-tap

Personal Homebrew tap for [DWE Digital](https://dwe.dev) tools.

## Saccade — the red-letter speed reader

System-wide [Spritz-style](https://saccade.dwe.dev) RSVP speed reading:
select text in any macOS app, press `⌘⌥⇧R`, and read one word at a time at a
fixed focal point. [saccade.dwe.dev](https://saccade.dwe.dev)

```sh
brew tap dwedigital/tap && brew trust dwedigital/tap
brew install --cask saccade
```

(Homebrew 6 requires trusting third-party taps once.)

(The app is not yet notarized; the cask clears the macOS quarantine flag on
install so it opens without Gatekeeper prompts.)

Then grant the Accessibility permission on first use:
System Settings → Privacy & Security → Accessibility → Saccade.

Universal build: Apple Silicon and Intel Macs.
