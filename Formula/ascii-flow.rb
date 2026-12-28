class AsciiFlow < Formula
  desc "ASCII ocean screensaver: fish schools hunted by ASCII sharks"
  homepage "https://github.com/iman1704/ascii-flow"
  url "https://github.com/iman1704/ascii-flow/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5c9703ef50907d443edd4202e62248f2cd616b50e46f55fc702b7641c2f66dd1"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"asciiflow", ldflags: "-s -w"), "."
  end

  test do
    assert_match "screensaver", shell_output("#{bin}/asciiflow --help")
  end
end
