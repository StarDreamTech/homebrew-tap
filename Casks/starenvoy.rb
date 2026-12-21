cask "starenvoy" do
  version "2.5.1"
  sha256 "968af105ce258e29c817898d5c21051ab8678b7211d6b2130c82bfbbbd9a9786"

  url "https://github.com/StarDreamTech/StarEnvoy/releases/download/v#{version}/StarEnvoy-macOS-arm64.zip"
  name "StarEnvoy"
  name "星使"
  desc "Desktop assistant for filtering job listings on BOSS Zhipin"
  homepage "https://github.com/StarDreamTech/StarEnvoy"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "StarEnvoy.app"

  caveats <<~EOS
    StarEnvoy is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the release notes before installing.
    https://github.com/StarDreamTech/StarEnvoy/releases/tag/v#{version}
  EOS
end
