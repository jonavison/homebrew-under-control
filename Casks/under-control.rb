# Source of truth for the jonavison/homebrew-under-control tap.
# After each release: update version/sha256 here, copy into the tap repo, push.
cask "under-control" do
  version "0.1.1"
  sha256 "c1eebbb159960db61d8b93ed71c985149bb62f2fc76e32c4a44b6f0767ba5676"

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
