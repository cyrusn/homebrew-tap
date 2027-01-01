class Dfm < Formula
  desc "Cross-platform dotfiles and package-list manager using GNU Stow and cloud sync"
  homepage "https://github.com/cyrusn/dotfiles-manager"
  url "https://github.com/cyrusn/dotfiles-manager/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6a4e2b0e3e31a12342e04c2dd7608057580c4d652eb6d4a474865fb3116e35d4"
  license "MIT"

  depends_on "fzf"
  depends_on "jq"
  depends_on "python3"
  depends_on "stow"

  def install
    libexec.install "dfm", "config", "core", "lib", "managers"
    bin.install_symlink libexec/"dfm"
  end

  def caveats
    <<~EOS
      Initialize your config in ~/.config/dfm/:
        dfm init
    EOS
  end

  test do
    assert_match "Usage: dfm", shell_output("#{bin}/dfm --help")
  end
end
