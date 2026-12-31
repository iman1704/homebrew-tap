class Naskah < Formula
  desc "TUI markdown note browser"
  homepage "https://github.com/iman1704/naskah"
  version "0.5.0"
  license "MIT"

  livecheck do
    url "https://github.com/iman1704/naskah"
    strategy :github_latest
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.5.0/naskah-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "7e1aa05aff0fad1875d35159f5b4246a31bfffc4350de8461984b03b6c9febf3"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.5.0/naskah-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "78775f2cc99efd1769c272511265fc2a39a43fb9979be34178fb2de199b22556"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.5.0/naskah-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac3de1c5fb4d8cc11e6fd750fb1d89aeb69fbeed5074c9c935c0a2e79f905dae"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.5.0/naskah-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "775c7a9b53b3b0b6559a3263d41cfa79930f2d2780d47d075713ef2319246839"
    end
  else
    odie "Naskah supports macOS and Linux only."
  end

  def install
    bin.install "naskah"
  end

  post_install_steps do
    on_macos do
      run(
        "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{prefix}}"],
        must_succeed: false,
        print_stderr: false,
      )
    end
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      Naskah is not notarized by Apple. Homebrew attempts to clear the
      quarantine attribute during install; if macOS still blocks it, run:

        xattr -dr com.apple.quarantine "#{prefix}"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/naskah --version")
  end
end
