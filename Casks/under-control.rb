# Source of truth for the jonavison/homebrew-under-control tap.
# After each release: update version/sha256 here, copy into the tap repo, push.
cask "under-control" do
  version "0.1.4"
  sha256 "045021dcfc51f5614bcb9ba2ba458251c8828f410d190efdd571477a025811c2"

  # Binaries ship from the public tap repo so downloads stay public if the
  # source repo is private (needed for a future Pro edition).
  url "https://github.com/jonavison/homebrew-under-control/releases/download/v#{version}/UnderControl-#{version}.zip"
  name "UnderControl"
  desc "Menu-bar per-app volume, routing, and device effects for macOS"
  homepage "https://github.com/jonavison/homebrew-under-control"

  # Installs its own updates (Sparkle), so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: :tahoe

  app "UnderControl.app"

  zap trash: [
    "~/Library/Caches/com.avison-soft.UnderControl",
    "~/Library/HTTPStorages/com.avison-soft.UnderControl",
    "~/Library/Preferences/com.avison-soft.UnderControl.plist",
  ]
end
