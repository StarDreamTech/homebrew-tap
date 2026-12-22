cask "starenvoy" do
  version "2.5.2"
  sha256 "2dce396847884b5b15ba60c2be7ba0d602dac43eb95e54d62e7bdf61613ecf72"

  url "https://github.com/StarDreamTech/StarEnvoy/releases/download/v#{version}/StarEnvoy-macOS-arm64.zip"
  name "StarEnvoy"
  name "星使"
  desc "Desktop assistant for filtering job listings on BOSS Zhipin"
  homepage "https://github.com/StarDreamTech/StarEnvoy"

  depends_on arch: :arm64
  depends_on :macos

  app "StarEnvoy.app"

  caveats <<~EOS
    StarEnvoy is ad-hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the release notes before installing.
    https://github.com/StarDreamTech/StarEnvoy/releases/tag/v#{version}
  EOS
end
