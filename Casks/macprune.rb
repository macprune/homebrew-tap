cask "macprune" do
  arch arm: "aarch64", intel: "x64"

  version "3.0.0"
  sha256 arm:   "45caeae45bbc5942616a65dab9ba12e14632a87b7e8c2f95fc339fd678ec9cb2",
         intel: "6e2306988c787835bb45cd31cda1ae701d4dd2c7feb3cdd342a9f52c293ce4a0"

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
