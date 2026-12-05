cask "harbor" do
  arch arm: "Apple-Silicon", intel: "Intel"
  version "1.10.0"

  on_arm do
    sha256 "a3846e9b29b23b2b92f46cb16b730225b078242085b62022b16f9160620931cd"
  end
  on_intel do
    sha256 "6ae0b26789d34d5463553d607f05d679ed7f1f40f829262cc72fc8ca65c1a5c8"
  end

  url "https://github.com/thsnkhn/harbor/releases/download/v#{version}/Harbor-#{version}-#{arch}.dmg"
  name "Harbor"
  desc "Download manager for URLs, magnet links, and torrent files"
  homepage "https://github.com/thsnkhn/harbor"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Harbor.app"

  zap trash: [
    "~/Library/Application Support/Harbor",
    "~/Library/Caches/co.hapy.harbor",
    "~/Library/HTTPStorages/co.hapy.harbor",
    "~/Library/Preferences/co.hapy.harbor.plist",
    "~/Library/Saved Application State/co.hapy.harbor.savedState",
  ]
end
