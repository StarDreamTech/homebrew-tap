cask "starenvoy" do
  version "2.11.0"
  sha256 "179b63362595ca41baafd8ebda9a84641ec80ef3e95ef693b4f343bb163d9ea7"

  url "https://github.com/StarDreamTech/StarEnvoy/releases/download/v#{version}/StarEnvoy-macOS-arm64.zip"
  name "StarEnvoy"
  name "星使"
  desc "Desktop assistant for filtering jobs on BOSS Zhipin and Yupao"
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
