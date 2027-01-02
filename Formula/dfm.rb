class Dfm < Formula
  desc "Cross-platform dotfiles and package-list manager using GNU Stow and cloud sync"
  homepage "https://github.com/cyrusn/dotfiles-manager"
  url "https://github.com/cyrusn/dotfiles-manager/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "5773310c6674aba3dfc4f8bd6edb7e8cd18875293bc5b124098e968bd111ebee"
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
