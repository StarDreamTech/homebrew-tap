cask "starjump" do
  version "0.2.2"
  sha256 "294e5c185db8d3e99247dd286330ade6ed06c96b2226a0b602efc9773180edfe"

  url "https://github.com/StarDreamTech/StarJump/releases/download/v#{version}/StarJump-#{version}-macos-universal.zip"
  name "StarJump"
  name "星跃"
  desc "Preview windows from the Dock, switch apps with hotkeys and tile windows"
  homepage "https://github.com/StarDreamTech/StarJump"

  depends_on macos: :sonoma

  app "StarJump.app"

  caveats <<~EOS
    StarJump requires Accessibility access to switch windows.
    Screen Recording is required for thumbnails. Without it, StarJump shows window titles.
    If access stops working after an upgrade, use 修复授权 or 修复录屏 in StarJump settings.
    This build is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the release notes before installing.
    https://github.com/StarDreamTech/StarJump/releases/tag/v#{version}
  EOS
end
