class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.25"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.25/hvn-2026.12.25-darwin-arm64.tar.gz"
      sha256 "ba6b648ec1e55788e2261e86370e38a6d9b6751dd890e69b3d89ca610c73f47e"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.25/hvn-2026.12.25-darwin-amd64.tar.gz"
      sha256 "d6c03e187f10c59114661b18ea524a3b08e3ccedc76ded21f327d60ba7de18cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.25/hvn-2026.12.25-linux-arm64.tar.gz"
      sha256 "c4cd45120cba49ff1a84427d75c1b124a77b57a2465396ad2a156d4bd7eed44a"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.25/hvn-2026.12.25-linux-amd64.tar.gz"
      sha256 "be3d9b45c9a09b755ee1b1cd53cc109eca1f8702045b37c8511d5b6c2c4e97b2"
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
