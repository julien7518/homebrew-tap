cask "wallswitch" do
  version "0.2.3"
  sha256 "768bc52fd2c9d5c2dc53160279e5eaf12aa964aa4acfde15eb77ebdc9df4c09f"

  url "https://github.com/julien7518/WallSwitch/releases/download/v#{version}/WallSwitch-#{version}-macOS.dmg"
  name "WallSwitch"
  desc "Automatically switches wallpapers between Light and Dark Mode"
  homepage "https://github.com/julien7518/WallSwitch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "WallSwitch.app"

  uninstall quit:       "com.julien.WallSwitch",
            login_item: "WallSwitch"

  zap trash: [
    "~/Library/Application Support/Wallpapers/.import-*",
    "~/Library/Application Support/Wallpapers/{Light,Dark}.*",
    "~/Library/Caches/com.julien.WallSwitch",
    "~/Library/HTTPStorages/com.julien.WallSwitch",
    "~/Library/Preferences/com.julien.WallSwitch.plist",
    "~/Library/Saved Application State/com.julien.WallSwitch.savedState",
  ], rmdir: "~/Library/Application Support/Wallpapers"
end
