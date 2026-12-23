cask "stardream-newtab" do
  version "1.7.0"
  sha256 "24f0e777ee23a97846a04f877b818c3bc1ec9646964fd7e50a11c90bdde4d9ab"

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
