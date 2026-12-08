class Docbake < Formula
  desc "Multi-format Markdown documentation compiler"
  homepage "https://github.com/growler/docbake"
  license "MIT"

  depends_on "typst" => :recommended
  depends_on "d2" => :optional
  depends_on "mermaid-cli" => :optional
  depends_on "plantuml" => :optional

  on_macos do
    on_arm do
      url "https://github.com/growler/docbake/releases/download/v0.5.0/docbake-darwin-arm64.tar.gz"
      sha256 "16c61f45bb6194b15c870c54be0f42f07f120a82f8b0ad900f5631a317106e48"
    end
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.5.0/docbake-darwin-amd64.tar.gz"
      sha256 "f29ecabd10f3336c4e66fcb39ffa62553c11809a1a8e91d6a5ed1d9470cca2ef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.5.0/docbake-linux-amd64.tar.gz"
      sha256 "7869378d4df462d7ad77acfb09a17211bfb165fb202f496dcd4d00c679a34c16"
    end
  end

  def install
    bin.install "docbake"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbake --version")
  end
end
