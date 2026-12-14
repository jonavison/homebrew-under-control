# Source of truth for the jonavison/homebrew-under-control tap.
# After each release: update version/sha256 here, copy into the tap repo, push.
cask "under-control" do
  version "0.1.5"
  sha256 "ce3561f69b7a0c933eb2d1fbbe905e9755639b9d9f4878db1c1e85e2545568b5"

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
