cask "easy-control-edit" do
  version "2.0.0"
  sha256 "7eb49ff4c2c89fe2b3e47048bb0259338d2d8891db3b61eba37935c87c78a76c"

  url "https://github.com/appsscriptdev/worlde-easycontrol-edit/releases/download/v#{version}/Easy-Control-Edit-macOS-v#{version}.zip"
  name "Easy Control Edit"
  desc "Native Apple Silicon CoreMIDI editor for the WORLDE EasyControl.9"
  homepage "https://github.com/appsscriptdev/worlde-easycontrol-edit"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Easy Control Edit.app"

  zap trash: [
    "~/Library/Preferences/com.worlde.easycontroledit.arm64.plist",
    "~/Library/Saved Application State/com.worlde.easycontroledit.arm64.savedState",
  ]

  caveats <<~EOS
    Easy Control Edit is ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks the first launch, right-click the app and choose Open, or run:
      xattr -cr "/Applications/Easy Control Edit.app"
  EOS
end
