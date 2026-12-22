cask "starpersona-pro" do
  version "0.2.7"
  sha256 "45b8da3d3bcc74910b1eee6d506172efeb0226ebe4d0f0fef6dd97bb763a55ed"

  # Let GitHub CLI authenticate private release downloads with its own login.
  private_release = Class.new(AbstractFileDownloadStrategy) do
    define_method(:fetch) do |timeout: nil|
      next if cached_location.exist?

      gh = HOMEBREW_PREFIX/"bin/gh"
      raise "Install GitHub CLI and sign in with access to StarPersona Pro" unless gh.executable?

      cached_location.dirname.mkpath
      require "tempfile"
      Tempfile.create("starpersona-pro", cached_location.dirname) do |file|
        file.close
        system_command! gh, args:    ["release", "download", "v#{version}",
                                      "--repo", "StarDreamTech/StarPersona-Pro",
                                      "--pattern", File.basename(url),
                                      "--output", file.path, "--clobber"],
                            timeout: timeout
        File.rename(file.path, cached_location)
      end
      create_symlink_to_cached_download(cached_location)
    end
  end

  url "https://github.com/StarDreamTech/StarPersona-Pro/releases/download/v#{version}/StarPersona-Pro-#{version}-macos-arm64.zip",
      using: private_release
  name "StarPersona Pro"
  name "星相 Pro"
  desc "Local browser workspace manager for multiple profiles"
  homepage "https://github.com/StarDreamTech/StarPersona-Pro"

  depends_on arch: :arm64
  depends_on formula: "gh"
  depends_on :macos

  app "StarPersona Pro.app"
end
