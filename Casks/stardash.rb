cask "stardash" do
  version "0.5.1"
  sha256 "da3120a2408ce05ca46c460c17093a6e85cbe65fca2474b5d60c5af7803f401a"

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
