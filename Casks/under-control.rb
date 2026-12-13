# Source of truth for the jonavison/homebrew-under-control tap.
# After each release: update version/sha256 here, copy into the tap repo, push.
cask "under-control" do
  version "0.1.0"
  sha256 "fbfa178c9ac5d2036aae300737cae6faade54778967ad2a1557adc32564dad56"

  # Binaries ship from the public tap repo so downloads stay public if the
  # source repo is private (needed for a future Pro edition).
  url "https://github.com/jonavison/homebrew-under-control/releases/download/v#{version}/UnderControl-#{version}.zip"
  name "UnderControl"
  desc "Menu-bar per-app volume, routing, and device effects for macOS"
  homepage "https://github.com/jonavison/homebrew-under-control"

  depends_on macos: :tahoe

  app "UnderControl.app"

  zap trash: [
    "~/Library/Preferences/com.avison-soft.UnderControl.plist",
  ]
end
