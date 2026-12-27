class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.31.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-aarch64-apple-darwin-v0.31.0.tar.gz"
    sha256 "fa85e9246765e5f875633faeb08220af81ccca66e646b2c4eea7d7b893b0257f"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-x86_64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "667afc30116312f08b5262d2c1004b8f03c2a65e2853099ae19e703856ef1a7e"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.31.0/pdks-aarch64-unknown-linux-musl-v0.31.0.tar.gz"
      sha256 "f40fd0a1a0e3e7ea34f6d4cbd35c6a6951daaf12af90998c88d6e230e0fdbc25"
    end
  end

  def install
    bin.install "pdks"
  end
end
