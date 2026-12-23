cask "stardream-newtab" do
  version "1.8.2"
  sha256 "8133f64c5ed87fb3ceb1a06d58066b4c0e31e53e260d9341685e440316b1cf53"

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
