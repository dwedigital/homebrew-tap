cask "saccade" do
  version "0.1.10"
  sha256 "5f606670c9ceccc7c962cf184d7b5c869f9443bd399f09dfac5bc5e67371250f"

  url "https://saccade.dwe.dev/download/Saccade-#{version}-universal.zip"
  name "Saccade"
  desc "System-wide Spritz-style RSVP speed reader — the red-letter speed reader"
  homepage "https://saccade.dwe.dev"

  depends_on macos: :ventura

  app "Saccade.app"

  # Quit the running instance on upgrade/uninstall — otherwise the old
  # process keeps running from the deleted bundle and "nothing changes".
  uninstall quit: "com.dwedigital.saccade"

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
