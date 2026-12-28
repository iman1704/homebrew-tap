class Naskah < Formula
  desc "TUI markdown note browser"
  homepage "https://github.com/iman1704/naskah"
  version "0.4.0"
  license "MIT"

  livecheck do
    url "https://github.com/iman1704/naskah"
    strategy :github_latest
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.4.0/naskah-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "377d42187338b66b6e644164ad1c8a9cb0f634618c1a0f84a5e28db1b056e034"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.4.0/naskah-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "d46e90aa1709db3ae26d58f9df2bcb126ed601a854e00e0f814d5707e498b623"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.4.0/naskah-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a4353f2306e6614923ae91649251d61cefe3e5e3c2eb1e31d8b444081599ff3"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.4.0/naskah-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6cf99b8f7cad63ab806a9a9f803275d6d00e701c751ffdf7b1adb9b40f642c7"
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
