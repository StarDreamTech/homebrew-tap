cask "starport" do
  version "0.1.0"
  sha256 "a42413c64d387493d7ec960062ef44677d6e2017aa70a5e25205a6585b6c986e"

  url "https://github.com/StarDreamTech/StarPort/releases/download/v#{version}/StarPort-#{version}-macos-arm64.zip"
  name "StarPort"
  name "星梯"
  desc "Native Rust GPU desktop app for managing local loopback SOCKS5 proxy exits"
  homepage "https://github.com/StarDreamTech/StarPort"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "StarPort.app"
end
