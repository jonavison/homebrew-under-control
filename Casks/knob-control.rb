# Source of truth for the jonavison/homebrew-knob-control tap.
# After each release: update version/sha256 here, copy into the tap repo, push.
cask "knob-control" do
  version "0.1.0"
  sha256 "07b33edee2dcc5b2a42c3dbc87f901dc09f3a6d9a16a8a29a0fa0c0a024e76f1"

  # Binaries ship from the public tap repo so downloads stay public if the
  # source repo is private (needed for a future Pro edition).
  url "https://github.com/jonavison/homebrew-knob-control/releases/download/v#{version}/KnobControl-#{version}.zip"
  name "KnobControl"
  desc "Menu-bar per-app volume, routing, and device effects for macOS"
  homepage "https://github.com/jonavison/homebrew-knob-control"

  depends_on macos: :tahoe

  app "KnobControl.app"

  zap trash: [
    "~/Library/Preferences/com.avison-soft.KnobControl.plist",
  ]
end
