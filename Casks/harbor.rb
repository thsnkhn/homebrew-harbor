cask "harbor" do
  arch arm: "Apple-Silicon", intel: "Intel"
  version "1.10.1"

  on_arm do
    sha256 "b7640181f054c14cc5569c1ed6d9fd09d26f10efcba9e4bc36ce06e968dac1a1"
  end
  on_intel do
    sha256 "2fa67c94a75bf89a3236c47fa571f0fa9546b2000220a4f43635009bafc79dc6"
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
