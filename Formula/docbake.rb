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
      url "https://github.com/growler/docbake/releases/download/v0.6.0/docbake-darwin-arm64.tar.gz"
      sha256 "93f6609332c9fb8171342412133dbad0c14aa00abee5472e4f383b2542e1617f"
    end
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.6.0/docbake-darwin-amd64.tar.gz"
      sha256 "472e484b8fd3ae66a29e5e630e3d00a66c079377fbdb8296db3ee3dac1e185cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/growler/docbake/releases/download/v0.6.0/docbake-linux-arm64.tar.gz"
      sha256 "5e60b3ce496129edc04632a205a394184482572f5e87760fe4de445685a62394"
    end
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.6.0/docbake-linux-amd64.tar.gz"
      sha256 "3a2dd3cbfcbfbcaa2d3085a01decea3b7c9bea99e29f413b8a44be4bd80d3b86"
    end
  end

  def install
    bin.install "docbake"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbake --version")
  end
end
