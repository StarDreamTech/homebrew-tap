cask "starfolio" do
  version "0.3.0"
  sha256 "b05cc691c5f4f62daade89265f5235f7cff4242aa008d3cf5b199e7764c2ce7d"

  url "https://github.com/StarDreamTech/StarFolio/releases/download/v#{version}/StarFolio-#{version}-macos-arm64.zip"
  name "StarFolio"
  name "星藏"
  desc "Offline reader for archived articles, discussions and public X posts"
  homepage "https://github.com/StarDreamTech/StarFolio"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "StarFolio.app"
  binary "#{appdir}/StarFolio.app/Contents/MacOS/folio"

  caveats <<~EOS
    This build is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Read the release notes before installing.
    https://github.com/StarDreamTech/StarFolio/releases/tag/v#{version}
  EOS
end
