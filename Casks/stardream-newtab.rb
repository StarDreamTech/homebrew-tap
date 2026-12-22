cask "stardream-newtab" do
  version "1.3.0"
  sha256 "0bab2c0a9c4a0aa1e1ee78f8cb84f756e017aef4a7a47f5fae8881980edf223d"

  url "https://github.com/StarDreamTech/stardream-newtab-releases/releases/download/v#{version}/stardream-newtab-macos.tar.gz"
  name "StarDream NewTab"
  name "星梦启航"
  desc "New tab extension for Chrome and Edge with search, shortcuts and news"
  homepage "https://github.com/StarDreamTech/stardream-newtab-releases"

  artifact "stardream-newtab", target: "~/Library/Application Support/StarDream NewTab"

  caveats <<~EOS
    In chrome://extensions or edge://extensions enable Developer mode and
    choose Load unpacked. Select ~/Library/Application Support/StarDream NewTab.
    After brew upgrade, click Reload on the extension to use the new files.
  EOS
end
