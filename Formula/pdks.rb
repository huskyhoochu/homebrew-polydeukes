class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-aarch64-apple-darwin-v0.32.4.tar.gz"
    sha256 "2867ed3c4b4e24cf22d7e3cb4d065484752514b852da7f8c3c64f7d3622bddbf"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-x86_64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "435defeec272bdd387fee03110eb13c9079d5c0bf0f59cd6d6c0080348a8b813"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.4/pdks-aarch64-unknown-linux-musl-v0.32.4.tar.gz"
      sha256 "0e0cf6cab393aaaceb55295ea38101a4a6afa5c4de47b363a7867d11c2a4e51f"
    end
  end

  def install
    bin.install "pdks"
  end
end
