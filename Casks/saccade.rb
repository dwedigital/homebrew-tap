cask "saccade" do
  version "0.1.1"
  sha256 "6c3f467449c0d2d626d26cbde29601d527374883803e223be40914de525d78f1"

  url "https://saccade.dwe.dev/download/Saccade-#{version}-arm64.zip"
  name "Saccade"
  desc "System-wide Spritz-style RSVP speed reader — the red-letter speed reader"
  homepage "https://saccade.dwe.dev"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Saccade.app"

  # The app is not yet notarized; Homebrew 6 removed --no-quarantine, so this
  # personal-tap cask clears the quarantine flag itself (disclosed in caveats).
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Saccade.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/saccade",
  ]

  caveats <<~EOS
    Saccade is not yet signed or notarized; this cask removes the macOS
    quarantine flag on install so the app opens without Gatekeeper prompts.

    The global hotkey (⌘⌥⇧R: speed-read the selected text in any app) needs
    the Accessibility permission:
      System Settings → Privacy & Security → Accessibility → enable Saccade
    Re-grant it after each update — the permission is tied to the build until
    the app is signed.
  EOS
end
