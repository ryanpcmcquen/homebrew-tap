class Alleyuup < Formula
  desc "Safe unattended macOS upgrades plus a per-machine dotfiles manager"
  homepage "https://github.com/ryanpcmcquen/alleyuup"
  url "https://github.com/ryanpcmcquen/alleyuup/archive/refs/tags/v1.6.2.tar.gz"
  sha256 "c876f211cb493989af398207b7d630aa29d3b5a174ab18be6eb158b9029b83a1"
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
