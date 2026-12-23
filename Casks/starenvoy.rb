cask "starenvoy" do
  version "2.6.1"
  sha256 "40f0aac82b6704e08d80e89fbb6303f6c07604201ad6a9cea5f8bb6d7878ac96"

  url "https://github.com/StarDreamTech/StarEnvoy/releases/download/v#{version}/StarEnvoy-macOS-arm64.zip"
  name "StarEnvoy"
  name "星使"
  desc "Desktop assistant for filtering job listings on BOSS Zhipin"
  homepage "https://github.com/StarDreamTech/StarEnvoy"

  depends_on arch: :arm64
  depends_on :macos

  app "StarEnvoy.app"
  binary "#{appdir}/StarEnvoy.app/Contents/MacOS/starenvoy"

  caveats <<~EOS
    StarEnvoy is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the release notes before installing.
    https://github.com/StarDreamTech/StarEnvoy/releases/tag/v#{version}
  EOS
end
