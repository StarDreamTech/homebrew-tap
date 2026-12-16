cask "starfolio" do
  version "0.3.2"
  sha256 "e10841c953b5518a107702cf2b2b5de9bdc165feb5089c4c65259181a7239dea"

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
