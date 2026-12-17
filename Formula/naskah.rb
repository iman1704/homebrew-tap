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
      sha256 "c395ef5cc55d96497767d7eb29034d6ce4dfe2d64425a4c1b406ab83d8c13f71"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.2.0/naskah-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b23e6496bf36f9dbefd55dce16fca7e6571ddbeacadbfdaf5ba5e0cc669010c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iman1704/naskah/releases/download/v0.2.0/naskah-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3594f6f0edbf2a0965ba69899ef845173f55576ef3a824bd0724179dfce03510"
    else
      url "https://github.com/iman1704/naskah/releases/download/v0.2.0/naskah-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77a8a459aa8c24731ff69a5fb76ebefbd8688b5ca061225454853edfb59a81b2"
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
