cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.22"
  sha256 arm:   "d15b86f5d34b5a7137fdb6120f2a0e38caf4ddc61386767a783cad2941837268",
         intel: "56cddd64a787aa509e1ef9dca99fd65df2cc9f0660c2a14c616a62c6a9a44628"

  url "https://github.com/PhamHungTien/PHTV/releases/download/v#{version}/PHTV-#{version}-#{arch}.dmg"
  name "PHTV"
  name "Precision Hybrid Typing Vietnamese"
  desc "Vietnamese input method"
  homepage "https://phamhungtien.com/PHTV/"

  auto_updates true
  depends_on macos: :sonoma

  app "PHTV.app"

  uninstall quit: "com.phamhungtien.phtv"

  zap trash: [
    "~/Library/Application Support/PHTV",
    "~/Library/Caches/com.phamhungtien.phtv",
    "~/Library/HTTPStorages/com.phamhungtien.phtv",
    "~/Library/Logs/PHTV",
    "~/Library/Preferences/com.phamhungtien.phtv.plist",
  ]
end
