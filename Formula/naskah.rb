class Naskah < Formula
  desc "TUI markdown note browser"
  homepage "https://github.com/iman1704/naskah"
  version "0.4.1"
  license "MIT"

  livecheck do
    url "https://github.com/iman1704/naskah"
    strategy :github_latest
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.4.1/naskah-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "b32eba345c4ff9f1ea614b28d905d3fb03df52575e382a9f6e07d2b47f4d9952"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.4.1/naskah-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "e0e51135a3850d9d5b49988190d805770bb2889980fa5989cda5347f56608057"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.4.1/naskah-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aef9d934ac96836532edf4ad728126dca78ac2aed33225d72f2578dfbaddb375"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.4.1/naskah-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4916049f655080d60f5291ef688266126cd6f0c4a19c016917f79cb89235f160"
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
