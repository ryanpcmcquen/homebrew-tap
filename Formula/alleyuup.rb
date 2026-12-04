class Alleyuup < Formula
  desc "Safe unattended macOS upgrades plus a per-machine dotfiles manager"
  homepage "https://github.com/ryanpcmcquen/alleyuup"
  url "https://github.com/ryanpcmcquen/alleyuup/archive/refs/tags/v1.6.4.tar.gz"
  sha256 "51fe7b5a60d1d2b732ce1ceffde00786b02b16474176c69f77f2e1c43e2899fd"
  license "ISC"
  head "https://github.com/ryanpcmcquen/alleyuup.git", branch: "main"

  def install
    bin.install "bin/alleyuup", "bin/dots"
    fish_completion.install "completions/alleyuup.fish", "completions/dots.fish"
    zsh_completion.install "completions/_alleyuup", "completions/_dots"
  end

  test do
    assert_match "alleyuup v#{version}", shell_output("#{bin}/alleyuup --version")
    assert_match "dots v#{version}", shell_output("#{bin}/dots --version")
  end
end
