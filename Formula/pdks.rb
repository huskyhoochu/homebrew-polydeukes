class Pdks < Formula
  desc "The Polydeukes covenant judge: covenant check, init, explain and docs, with pdks-<name> executables on PATH run as pdks <name>."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.29.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-aarch64-apple-darwin-v0.29.0.tar.gz"
    sha256 "510f45df81e05ae8a14a40c1f376c82a8f06afa49f38165c8ab72b45ca639c66"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-x86_64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "e2e744de743c657a3867951096b05dfdf4ad2ff485b95dfc109ca1fcc7b55af2"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.29.0/pdks-aarch64-unknown-linux-musl-v0.29.0.tar.gz"
      sha256 "f1d6415ca7b420af22009d3036a541b835f46f5597552ebb23a015907461b0b6"
    end
  end

  def install
    bin.install "pdks"
  end
end
