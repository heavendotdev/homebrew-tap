class Hvn < Formula
  desc "Run Linux sandboxes on Heaven Runtime"
  homepage "https://runtime.heaven.dev/docs/cli"
  version "2026.12.17"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.17/hvn-2026.12.17-darwin-arm64.tar.gz"
      sha256 "b139ae69067f682f4cc7133e3d4901768220e5823619d0aeb7760661dab11d77"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.17/hvn-2026.12.17-darwin-amd64.tar.gz"
      sha256 "85eca25e04a7aed04e7dd394968966587b0ef367efc65d5f52afd32f64ad7bd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.17/hvn-2026.12.17-linux-arm64.tar.gz"
      sha256 "1496a8f4abf2d8cba6e29ddfbbf28595e4c0815b9ea4c244dbf4a28bcb8b0864"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.17/hvn-2026.12.17-linux-amd64.tar.gz"
      sha256 "ebaac100351d7661b3f0c28d6a2a9aa985241d386a2b4b69689d46e644a9f57a"
    end
  end

  def install
    bin.install "hvn"
  end

  test do
    assert_match "hvn #{version}", shell_output("#{bin}/hvn --version")
    assert_match "hvn sandbox create small nested", shell_output("#{bin}/hvn sandbox create --help")
  end
end
