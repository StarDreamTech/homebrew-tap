cask "starfolio" do
  version "0.10.1"
  sha256 "65c1605a51225543dd86396aa2a82b1e7f8237c78bd3857f164a2c29d5cba256"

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
