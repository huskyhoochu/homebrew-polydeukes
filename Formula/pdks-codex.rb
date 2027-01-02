class PdksCodex < Formula
  desc "The Polydeukes host adapter that connects Codex to the pdks covenant judge."
  homepage "https://github.com/huskyhoochu/polydeukes"
  version "0.32.6"
  license "MIT"

  depends_on "huskyhoochu/polydeukes/pdks"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-codex-aarch64-apple-darwin-v0.32.6.tar.gz"
    sha256 "300abcda6df5c5d5b6ad5b1710a91a7214f81a2564302d98d240a76ba288676b"
  end

  on_linux do
    on_intel do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-codex-x86_64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "551d8a8dfdda619d2b5a2cd38aa59a7ed762e5ae89bc6587e86c69f3478b012c"
    end
    on_arm do
      url "https://github.com/huskyhoochu/polydeukes/releases/download/v0.32.6/pdks-codex-aarch64-unknown-linux-musl-v0.32.6.tar.gz"
      sha256 "4733507c8602ec6533a79c38e7516a5db5df6d4401aa1aff716a03f45bb26cff"
    end
  end

  def install
    bin.install "pdks-codex"
  end
end
