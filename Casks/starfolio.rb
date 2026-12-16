cask "starfolio" do
  version "0.4.0"
  sha256 "69d99c1965e070821b8dffd905c870d0ae7746f1b879802072e86ae5fcf4348a"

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
