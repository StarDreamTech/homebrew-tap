cask "starjump" do
  version "0.2.0"
  sha256 "963005e8d092274a631bc91ad7bc529230c7f35c665ac4ba32f94a266bd140f9"

  url "https://github.com/StarDreamTech/StarJump/releases/download/v#{version}/StarJump-#{version}-macos-universal.zip"
  name "StarJump"
  name "星跃"
  desc "Preview windows from the Dock, switch apps with hotkeys and tile windows"
  homepage "https://github.com/StarDreamTech/StarJump"

  depends_on macos: :sonoma

  app "StarJump.app"

  caveats <<~EOS
    StarJump requires Accessibility access to switch windows.
    Screen Recording is optional for thumbnails.
    This build is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the release notes before installing.
    https://github.com/StarDreamTech/StarJump/releases/tag/v#{version}
  EOS
end
