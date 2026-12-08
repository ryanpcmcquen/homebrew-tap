class Alleyuup < Formula
  desc "Safe unattended macOS upgrades plus a per-machine dotfiles manager"
  homepage "https://github.com/ryanpcmcquen/alleyuup"
  url "https://github.com/ryanpcmcquen/alleyuup/archive/refs/tags/v1.6.5.tar.gz"
  sha256 "1fc65284b580de9be7bccfc2403dd764532f3b00663e1d80e34f1abd76fcf782"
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

      To connect this machine's config Gist, then link your configs:
        dots repo
        dots link
    EOS
  end

  test do
    assert_match "alleyuup v#{version}", shell_output("#{bin}/alleyuup --version")
    assert_match "dots v#{version}", shell_output("#{bin}/dots --version")
  end
end
