cask "macprune" do
  arch arm: "aarch64", intel: "x64"

  version "3.0.1"
  sha256 arm:   "c69c96c3bf620eab92ccc4ea2ecf97edd0ae617765218ffbdd0fd5339ef9b7df",
         intel: "47dd156367378b3acffb822a82ba57f31a1c20fc7871c35c21c2a2346b80470b"

  url "https://mp.cdn.macprune.com/releases/MacPrune_#{version}_#{arch}.dmg"
  name "MacPrune"
  desc "Find caches, large files and app leftovers to free disk space"
  homepage "https://macprune.com/"

  livecheck do
    url "https://mp.cdn.macprune.com/releases/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "MacPrune.app"

  uninstall quit: "com.macprune.cleaner"

  zap trash: [
    "~/Library/Application Support/com.macprune.cleaner",
    "~/Library/Caches/com.macprune.cleaner",
    "~/Library/Caches/macprune",
    "~/Library/LaunchAgents/MacPrune.plist",
    "~/Library/WebKit/com.macprune.cleaner",
    "~/Library/WebKit/macprune",
  ]
end
