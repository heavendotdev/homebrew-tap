class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.29"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.29/hvn-2026.12.29-darwin-arm64.tar.gz"
      sha256 "c1b8fd49bf9475372eebd47ba203783b25286ec9008cf4f4a33734b9d9c541b9"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.29/hvn-2026.12.29-darwin-amd64.tar.gz"
      sha256 "edd1388f3e46c1a65d40e6f246a75f9df9c1c289a96bbd626e0ca41dadb9a2f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.29/hvn-2026.12.29-linux-arm64.tar.gz"
      sha256 "6c0519cf65351573022659ebc0ab6b4e30f05c350950928254a8a4f26f028d9c"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.29/hvn-2026.12.29-linux-amd64.tar.gz"
      sha256 "158e693367f93284eda51f58341754cf7bb3b4a0686d36434e10fae8fad042dc"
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
