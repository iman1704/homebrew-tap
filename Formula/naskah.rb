class Naskah < Formula
  desc "TUI markdown note browser"
  homepage "https://github.com/iman1704/naskah"
  version "0.3.0"
  license "MIT"

  livecheck do
    url "https://github.com/iman1704/naskah"
    strategy :github_latest
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.3.0/naskah-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "75e7a82f72a4f8337bc6d8a11d66f43ac527117174ac3b5344802ad57564d66b"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.3.0/naskah-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "08b34e186a7010f195299c821f43c3e2af55ee94815a951d5306dea4fce9aa94"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.3.0/naskah-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36e2a9e8371ad8e2f0bfc42bd9042ac06e0ba0b715f6cd25f2493b2ee94fcd8f"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.3.0/naskah-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dbcb1c4d840edd64e1f2e3bd5fe235dbe5f09f95c209a22ad454fcbde3abe3a1"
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
