class Dfm < Formula
  desc "Cross-platform developer files, dotfiles, and package-list manager via GNU Stow"
  homepage "https://github.com/cyrusn/developer-files-manager"
  url "https://github.com/cyrusn/developer-files-manager/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "fb818443e11c2d9c96ba93b3e536c7e4568296a38f751ce4b7d9bcaaae1b3e9d"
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
