cask "saccade" do
  version "0.1.11"
  sha256 "f35a3c661066a6ec18f94b4b501a40ac7f41d38bef59e3e6730d2a5ff21eca1e"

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
    
    Since 0.1.11 the app is signed with a stable identity, so this grant
    survives upgrades — you only do it once.
  EOS
end
