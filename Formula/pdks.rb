class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-aarch64-apple-darwin-v0.32.2.tar.gz"
    sha256 "527698ed7e0dd9cea207bc9107c3d9ccea4f38cacde0e7b32d23e05d4637e9c7"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-x86_64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "62406bb9d3bb893dcb8f92113bde0a70f7be24ddf972051832f7e0d4c762cf9a"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.2/pdks-aarch64-unknown-linux-musl-v0.32.2.tar.gz"
      sha256 "5743c4176fd3732a5d06418407097036bb7ab012ac6f169a933c070a9869257e"
    end
  end

  def install
    bin.install "pdks"
  end
end
