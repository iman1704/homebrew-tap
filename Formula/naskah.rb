class Naskah < Formula
  desc "TUI markdown note browser"
  homepage "https://github.com/iman1704/naskah"
  version "0.2.0"
  license "MIT"

  livecheck do
    url "https://github.com/iman1704/naskah"
    strategy :github_latest
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.2.0/naskah-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "d6e4c0cf4c4a07c7c0357d853786a87876a39b9f26932abbe2bf83ebbd90c667"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.2.0/naskah-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "da28888598b42429665a4c6ebd08f79be25a27690b3df864c5b487ee4184b3fb"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.2.0/naskah-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6f5a768028f2a74f8e1d65b6fa7992e7af79dc5c06e48558eebb2cc3fa520dc"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.2.0/naskah-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3dbea74e5d54a99eda70f464ea982731fee19cc7ca006b51046641da0329e36a"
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
