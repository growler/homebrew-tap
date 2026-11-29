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
      url "https://github.com/growler/docbake/releases/download/v0.3.1/docbake-darwin-arm64.tar.gz"
      sha256 "5689704c7f5f0be006f4b49f5f5e365308c921238bada480f9e79ea57078beec"
    end
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.3.1/docbake-darwin-amd64.tar.gz"
      sha256 "22f0f7a9b9a26624ec583bb2f36d31fc6ef02b013ed622e52f50ed94c2b050a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.3.1/docbake-linux-amd64.tar.gz"
      sha256 "ebe6a6b9c42dd9328c8b6a6169ffd887d7b4bf2425f353bda73fd8fc15768d0d"
    end
  end

  def install
    bin.install "docbake"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbake --version")
  end
end
