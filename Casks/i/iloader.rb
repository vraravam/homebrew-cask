cask "iloader" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "iloader-darwin-universal.dmg", linux: "iloader-linux-#{arch}.AppImage"

  version "2.4.7"
  sha256 arm:          "5865e5eaacdc30962d21d95a9775bbf0fcc41261d133f7c6eaa6d25d18011ad4",
         intel:        "5865e5eaacdc30962d21d95a9775bbf0fcc41261d133f7c6eaa6d25d18011ad4",
         arm64_linux:  "586da600fc425cce9ae1096c5f292168f34fcc5daac4ab9486340bd3429c29bf",
         x86_64_linux: "7b290ce2507ad7e158d66c30739ae32b4eae23c25b217f8622943d230e80b434"

  on_macos do
    auto_updates true

    app "iloader.app"

    zap trash: [
      "~/Library/Application Support/me.nabdev.iloader",
      "~/Library/Caches/me.nabdev.iloader",
      "~/Library/WebKit/me.nabdev.iloader",
    ]
  end
  on_linux do
    app_image "iloader-linux-#{arch}.AppImage", target: "iloader.AppImage"

    zap trash: "~/.local/share/me.nabdev.iloader"
  end

  url "https://github.com/nab138/iloader/releases/download/v#{version}/#{os}"
  name "iloader"
  desc "iOS Sideloading Companion"
  homepage "https://iloader.app/"
end
