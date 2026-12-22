cask "stardream-newtab" do
  version "1.4.0"
  sha256 "87f479291be01b71ae986a1a8f151dc65ffc4d6c52a64c787bb6a12f28b44a3b"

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
