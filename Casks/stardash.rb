cask "stardash" do
  version "0.4.1"
  sha256 "0b99a6c1bf65ffbbf2e012d813748eec400e7c79c386b7c1cc222114cae1a713"

  url "https://github.com/StarDreamTech/StarDash/releases/download/v#{version}/StarDash-#{version}-macos-arm64.zip"
  name "StarDash"
  name "星盘"
  desc "Menu bar system monitor with a keep-awake timer and Terminal shortcuts"
  homepage "https://github.com/StarDreamTech/StarDash"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "StarDash.app"
  binary "#{appdir}/StarDash.app/Contents/Resources/stardash-cli", target: "stardash"

  caveats <<~EOS
    This build is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Read the release notes before installing.
    https://github.com/StarDreamTech/StarDash/releases/tag/v#{version}
  EOS
end
