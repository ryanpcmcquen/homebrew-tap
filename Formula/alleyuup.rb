class Alleyuup < Formula
  desc "Safe unattended macOS upgrades plus a per-machine dotfiles manager"
  homepage "https://github.com/ryanpcmcquen/alleyuup"
  url "https://github.com/ryanpcmcquen/alleyuup/archive/refs/tags/v1.7.0.tar.gz"
  sha256 "49a1ffb6e34c70df923a1893b859e6517dbb1f7b4523c7418181b8a2157b3fdc"
  license "ISC"
  head "https://github.com/ryanpcmcquen/alleyuup.git", branch: "main"

  def install
    bin.install "bin/alleyuup", "bin/dots"
    fish_completion.install "completions/alleyuup.fish", "completions/dots.fish"
    zsh_completion.install "completions/_alleyuup", "completions/_dots"
  end

  def caveats
    <<~EOS
      alleyuup is managed by Homebrew; update it with:
        brew upgrade alleyuup

      Connect this machine's private config Gist, then link your configs:
        dots repo
        dots link

      `dots schedule install` configures the optional weekly background run.

      Upgrade this formula with `brew upgrade alleyuup`. The script detects
      Homebrew management and does not self-update its Cellar copy.
    EOS
  end

  test do
    assert_match "alleyuup v#{version}", shell_output("#{bin}/alleyuup --version")
    assert_match "(Homebrew)", shell_output("#{bin}/alleyuup --version")
    assert_match "dots v#{version}", shell_output("#{bin}/dots --version")
    assert_match "(Homebrew)", shell_output("#{bin}/dots --version")
    assert_match "Homebrew reports the latest version", shell_output("#{bin}/alleyuup --check")
  end
end
