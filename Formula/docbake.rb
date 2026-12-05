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
      url "https://github.com/growler/docbake/releases/download/v0.4.1/docbake-darwin-arm64.tar.gz"
      sha256 "22307adbc1e9c98a99c3e6a91e706a62fd52b08bf727ad4555fd88c806127b38"
    end
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.4.1/docbake-darwin-amd64.tar.gz"
      sha256 "dd37a6cdace984e609023502c3801f350a9a0a466f91105aa306fbba486ecbbf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.4.1/docbake-linux-amd64.tar.gz"
      sha256 "6534f66692f43f9be4cd23b1d3b76b7c0106f3dc72e28dce13347691099657ee"
    end
  end

  def install
    bin.install "docbake"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbake --version")
  end
end
