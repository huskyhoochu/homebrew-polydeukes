class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.34.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-aarch64-apple-darwin-v0.34.0.tar.gz"
    sha256 "d4f989b8cbe6af822bab17752a3cc5e29ab307ae7f8b351b4a726a182b54db31"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-x86_64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "f6b458bfa1eaa69d2b52c4d24725f825deeafa7b40e6342330742b6e25c691be"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.34.0/pdks-aarch64-unknown-linux-musl-v0.34.0.tar.gz"
      sha256 "8591c9539d11480f10e082e1926c535e3ec2c7782fc7f1afe0ea678c8c7fb593"
    end
  end

  def install
    bin.install "pdks"
  end
end
