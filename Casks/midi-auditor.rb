cask "midi-auditor" do
  version "1.0.0"
  sha256 "2e325eda6536c2cc5e40da3820ef2748606a56e8a338d226f1b3c8601b5d7e54"

  url "https://github.com/appsscriptdev/midi-auditor/releases/download/v#{version}/Midi-Auditor-macOS-v#{version}.zip"
  name "MIDI Auditor"
  desc "Hardware MIDI reverse-engineering, LED probe, auto-mapper, and virtual translator"
  homepage "https://github.com/appsscriptdev/midi-auditor"

  depends_on macos: ">= :sonoma"

  app "Midi Auditor.app"

  zap trash: [
    "~/Library/Preferences/com.midiauditor.studio.plist",
    "~/Library/Saved Application State/com.midiauditor.studio.savedState",
  ]

  caveats <<~EOS
    MIDI Auditor is ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks the first launch, right-click the app and choose Open, or run:
      xattr -cr "/Applications/Midi Auditor.app"
  EOS
end
