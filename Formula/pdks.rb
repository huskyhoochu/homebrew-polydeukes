class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.33.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-aarch64-apple-darwin-v0.33.0.tar.gz"
    sha256 "a68318c1e2e3e6c1749bd0f65ed7e5e646c53b620c5198f300ec37cb5a9b5bda"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-x86_64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "1704244b74d7fad1ce27b2ff3a0c6b2492fc8b4023177b73c5d4948ad5039432"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.33.0/pdks-aarch64-unknown-linux-musl-v0.33.0.tar.gz"
      sha256 "24a5b8b8b2a9d05d22f0420879831262d6fed8182bf65423c3f27e9fce712fe6"
    end
  end

  def install
    bin.install "pdks"
  end
end
