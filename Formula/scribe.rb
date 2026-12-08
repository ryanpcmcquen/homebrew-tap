class Scribe < Formula
  desc "Markdown knowledge base companion for AI-assisted software work"
  homepage "https://github.com/ryanpcmcquen/scribe"
  url "https://github.com/ryanpcmcquen/scribe/releases/download/0.7.1/scribe-0.7.1.tgz"
  sha256 "7c3b643e3ef3c485e673a26fa267f33e3654d86c0c14b1087e5278e7e6294a9d"
  license "MIT"

  depends_on "node"

  def install
    package_root = buildpath/"package"
    package_root = buildpath unless package_root.directory?
    package_dir = libexec/"package"
    package_dir.mkpath
    package_dir.install Dir[(package_root/"*").to_s]
    (bin/"scribe").write_env_script libexec/"package"/"dist"/"cli.js", {}
  end

  test do
    assert_match "scribe #{version}", shell_output("#{bin}/scribe --version")
    assert_match "catalog", shell_output("#{bin}/scribe --help")
  end
end
