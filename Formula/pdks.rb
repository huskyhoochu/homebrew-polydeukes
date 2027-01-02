class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-aarch64-apple-darwin-v0.32.5.tar.gz"
    sha256 "20aa455e5754dd8ee56e4262c7886be8edde2d6cf118ad0c5891cf9307be4ba4"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-x86_64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "c7c0d2a5575a83dad6e2462232389d038a52d0c0ca1683b5c14071aa62ea014c"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.5/pdks-aarch64-unknown-linux-musl-v0.32.5.tar.gz"
      sha256 "5a0ce649a53c94b6f805ad3c6191551e03e20f3e38213f59f98306a3ce729865"
    end
  end

  def install
    bin.install "pdks"
  end
end
