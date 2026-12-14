# Source of truth for the jonavison/homebrew-under-control tap.
# After each release: update version/sha256 here, copy into the tap repo, push.
cask "under-control" do
  version "0.1.3"
  sha256 "0de55fe90df3ebde38c1a4985d46e91102f6ded728df1d4daccb63e43f8e560c"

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
