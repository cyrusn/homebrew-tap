class Dfm < Formula
  desc "Cross-platform developer files, dotfiles, and package-list manager via GNU Stow"
  homepage "https://github.com/cyrusn/developer-files-manager"
  url "https://github.com/cyrusn/developer-files-manager/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "a34b153766598cbdcdc22c52cb9c73c121008cf0a159de9f5940558faa7621f3"
  license "MIT"

  depends_on "jq"
  depends_on "python3"
  depends_on "stow"

  def install
    libexec.install "dfm", "VERSION", "config", "core", "lib", "managers"
    bin.install_symlink libexec/"dfm"
  end

  def caveats
    <<~EOS
      Point dfm to your cloud/sync backup folder:
        dfm config ~/Dropbox/dfm-backup
    EOS
  end

  test do
    assert_match "Usage: dfm", shell_output("#{bin}/dfm --help")
    assert_match "dfm v#{version}", shell_output("#{bin}/dfm --version")
  end
end
