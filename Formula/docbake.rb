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
      url "https://github.com/growler/docbake/releases/download/v0.3.0/docbake-darwin-arm64.tar.gz"
      sha256 "6c11a0fa447981a7094f7cb98bd42e40dea2103575b0c82c6103abe40e0bccae"
    end
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.3.0/docbake-darwin-amd64.tar.gz"
      sha256 "0474253b81cc97b4782aa6392ff6c1d95ba2d077564a5888a9019ee482ac6a80"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.3.0/docbake-linux-amd64.tar.gz"
      sha256 "4d4b45ac5150df9b466b69e6f3c33f3c8778339365888d53f924314238612e52"
    end
  end

  def install
    bin.install "docbake"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbake --version")
  end
end
