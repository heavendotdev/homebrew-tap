class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.22"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.22/hvn-2026.12.22-darwin-arm64.tar.gz"
      sha256 "5dbb15e5f82cabbde45cb25197c18c57dcd3272e16c87e6a857016a5b87c3710"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.22/hvn-2026.12.22-darwin-amd64.tar.gz"
      sha256 "69961f9e405c4ebd0f7ad8eeb2202eba02135a12108a7519c1587d0a377b0f54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.22/hvn-2026.12.22-linux-arm64.tar.gz"
      sha256 "8520f7d1fc03850052ed2c1706e65b89ba561b32e222584050f452f52538ddbb"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.22/hvn-2026.12.22-linux-amd64.tar.gz"
      sha256 "bcd1e0ef9757c4dcd3849f6e4ada372c8f3250a6ec6a292a99d7c26458b80ebc"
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
