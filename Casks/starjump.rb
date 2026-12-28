cask "starjump" do
  version "0.2.1"
  sha256 "2657dd2105e7a72c7fc94f788f40cbd77c722ccafbab67b5b6f0fbba27040a46"

  url "https://github.com/StarDreamTech/StarJump/releases/download/v#{version}/StarJump-#{version}-macos-universal.zip"
  name "StarJump"
  name "星跃"
  desc "Preview windows from the Dock, switch apps with hotkeys and tile windows"
  homepage "https://github.com/StarDreamTech/StarJump"

  depends_on macos: :sonoma

  app "StarJump.app"

  caveats <<~EOS
    StarJump requires Accessibility access to switch windows.
    If access stops working after an upgrade, use 修复授权 in StarJump settings.
    Screen Recording is optional for thumbnails.
    This build is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the release notes before installing.
    https://github.com/StarDreamTech/StarJump/releases/tag/v#{version}
  EOS
end
