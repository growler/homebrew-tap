class Ostrya < Formula
  desc "OSTree repository tool in pure Rust"
  homepage "https://github.com/growler/ostrya"
  url "https://github.com/growler/ostrya/releases/download/v0.22.0/ostrya-darwin-arm64.tar.gz"
  sha256 "4f81a31d530d09d323ad431e9dd00f3643fb4ef2fc5fa0f678e63deff1c441ac"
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
