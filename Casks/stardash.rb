cask "stardash" do
  version "0.7.1"
  sha256 "3fd0c931ce519707f8517d16ffedc771c12478d72cead02633681ddea2819591"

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
