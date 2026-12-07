class Scribe < Formula
  desc "Markdown knowledge base companion for AI-assisted software work"
  homepage "https://github.com/ryanpcmcquen/scribe"
  url "https://github.com/ryanpcmcquen/scribe/releases/download/0.7.0/scribe-0.7.0.tgz"
  sha256 "2870d00cebd48012d4b3a8517eb3db44ca1443feff7676f3c392f36495968dbc"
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
