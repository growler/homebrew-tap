class Ostrya < Formula
  desc "OSTree repository tool in pure Rust"
  homepage "https://github.com/growler/ostrya"
  url "https://github.com/growler/ostrya/releases/download/v0.21.0/ostrya-darwin-arm64.tar.gz"
  sha256 "6c71a9c27acb2772bbe3813909a9c85a14f8851d1d4c8148df4a234e40cdb09f"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "gnupg" => :recommended

  def install
    bin.install "ostrya"
    man1.install Dir["man/*.1"]
    man5.install Dir["man/*.5"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ostrya --version")
  end
end
