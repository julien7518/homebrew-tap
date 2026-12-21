cask "wallswitch" do
  version "0.2.2"
  sha256 "53eadf7e4435872ff21e336c49d8f3a759d98e192cac55af16b1f4f5e483997c"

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
