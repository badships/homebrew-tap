cask "ohmymac" do
  version "0.3.0,20261211.1"
  sha256 "d62ac0b358ee58869eef3515bde88def12eb42659ddc86d53cb431079205a7db"

  url "https://github.com/badships/ohmymac-releases/releases/download/v0.3.0-beta.20261211.1/OhMyMacCleaner-0.3.0-20261211.1.dmg",
      verified: "github.com/badships/ohmymac-releases/"
  name "OhMyMac Cleaner"
  desc "Native macOS storage analyzer, transparent cache cleaner, and app uninstaller"
  homepage "https://github.com/badships/ohmymac-releases"

  livecheck do
    url "https://raw.githubusercontent.com/badships/ohmymac-releases/main/appcast.xml"
    strategy :sparkle
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "OhMyMacCleaner.app"

  zap trash: [
    "~/Library/Application Support/OhMyMacCleaner",
    "~/Library/Caches/com.badships.ohmymac.cleaner",
    "~/Library/HTTPStorages/com.badships.ohmymac.cleaner",
    "~/Library/Preferences/com.badships.ohmymac.cleaner.plist",
    "~/Library/Saved Application State/com.badships.ohmymac.cleaner.savedState",
    "~/Library/Logs/OhMyMacCleaner",
  ]
end
