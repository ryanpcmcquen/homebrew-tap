class Scribe < Formula
  desc "Markdown knowledge base companion for AI-assisted software work"
  homepage "https://github.com/ryanpcmcquen/scribe"
  url "https://github.com/ryanpcmcquen/scribe/releases/download/0.8.0/scribe-0.8.0.tgz"
  sha256 "76e2d28b44d068c77cdbf7c070ba25d4dc22b76e67bcc35cffc8d3027d585e39"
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
