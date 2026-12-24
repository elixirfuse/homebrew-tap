cask "jasper" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "42f363cb109daae8a1507e52941fcabb3ac41c4c219146e986eef60b5f390588",
         intel: "79ca2d681e670d1010903b23fa90a0dd5d8936fa9e1e2938a67d9c7993e4fa28"

  url "https://github.com/elixirfuse/jasper/releases/download/v#{version}/jasper_#{version}_#{arch}.dmg"
  name "Jasper"
  desc "Local-first Markdown vault editor with wikilinks and a graph view"
  homepage "https://github.com/elixirfuse/jasper"

  depends_on macos: :big_sur

  app "jasper.app"

  zap trash: [
    "~/Library/Application Support/com.whit3rabbit.jasper",
    "~/Library/Caches/com.whit3rabbit.jasper",
    "~/Library/Preferences/com.whit3rabbit.jasper.plist",
    "~/Library/Saved Application State/com.whit3rabbit.jasper.savedState",
  ]
end
