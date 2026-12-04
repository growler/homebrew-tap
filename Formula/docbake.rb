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
      url "https://github.com/growler/docbake/releases/download/v0.4.0/docbake-darwin-arm64.tar.gz"
      sha256 "4639c82a5ce26f7318d7d1a0582bf42be08be79f0d9233da275fd82a49c28143"
    end
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.4.0/docbake-darwin-amd64.tar.gz"
      sha256 "9d9c34917f7040656648ed7558dc19df6abffd8ab52d89f889f451e14dcfa726"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/growler/docbake/releases/download/v0.4.0/docbake-linux-amd64.tar.gz"
      sha256 "d92edefc2f270255e10f467c8d3b71e5d80bde97cb885839fa46553d481064ea"
    end
  end

  def install
    bin.install "docbake"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docbake --version")
  end
end
