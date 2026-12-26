class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.26"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.26/hvn-2026.12.26-darwin-arm64.tar.gz"
      sha256 "e9b660e0f9b97faa7a3ede726071cd91bbd933edddd02ec7467e93545001f018"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.26/hvn-2026.12.26-darwin-amd64.tar.gz"
      sha256 "32f8c926b6d49bccc21fce51e09f8003f5b86679762994d23090437a7e5a565c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.26/hvn-2026.12.26-linux-arm64.tar.gz"
      sha256 "cc8fbb55822de2a5ef9b3bccb75837452b9111c54567aad466769955df376a3c"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.26/hvn-2026.12.26-linux-amd64.tar.gz"
      sha256 "a4918eff948cd12a830e6353939f731ac90eb97427e264f8dd57fb9ad8cdb1a6"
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
