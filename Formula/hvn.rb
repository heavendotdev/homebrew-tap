class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.28"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.28/hvn-2026.12.28-darwin-arm64.tar.gz"
      sha256 "adfce87051b266f0f6f00f43885231df0b2acac078c2d5a090e11a29eeb204b1"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.28/hvn-2026.12.28-darwin-amd64.tar.gz"
      sha256 "6c667970feb15d500418c8b548ab007d705f40003d06b95e04a949fdcb6f58d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.28/hvn-2026.12.28-linux-arm64.tar.gz"
      sha256 "cab4c57a0c525cd8985186a847a81853dfaa7a6e25ffe542259b897acd248670"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.28/hvn-2026.12.28-linux-amd64.tar.gz"
      sha256 "8604ec9955c9182e7d4eca1243dc3d974c1fe6de5f3876c89cbcdad434f7f6b4"
    end
  end

  def install
    bin.install "hvn"
  end

  test do
    assert_match "hvn #{version}", shell_output("#{bin}/hvn --version")
    assert_match "hvn sandbox create large nested", shell_output("#{bin}/hvn sandbox create --help")
  end
end
