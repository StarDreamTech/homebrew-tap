cask "starjump" do
  version "0.2.3"
  sha256 "f4b8eb158775c43fc09de46a20e4e6ca04cdca62dbcc3bb465509d82bb970f7f"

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
    Use 检查并更新 in StarJump to upgrade with Homebrew and restart after installation.
    If both permissions stop working after an upgrade, use 一起修复 in StarJump settings.
    This build is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the release notes before installing.
    https://github.com/StarDreamTech/StarJump/releases/tag/v#{version}
  EOS
end
