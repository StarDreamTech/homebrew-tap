cask "starenvoy" do
  version "2.6.0"
  sha256 "7692662d58f4cb8e307ca58234d11bc9ad0b029fce722999cc70cb0b32ac0d48"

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
