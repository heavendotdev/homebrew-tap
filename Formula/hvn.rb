class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.23"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.23/hvn-2026.12.23-darwin-arm64.tar.gz"
      sha256 "63618171eaa21ea5d0757caf23ca1ec6e6ca4ca4b94224849980b6a2e03cd56b"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.23/hvn-2026.12.23-darwin-amd64.tar.gz"
      sha256 "c3361fd37ad16b30b4ee628c2701e70378a0fb189b9a7b0ba6bc036fa25a3a52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.23/hvn-2026.12.23-linux-arm64.tar.gz"
      sha256 "5c1fb64d617807995c5dd67fd2b622e1d68942fa8bcc51b1e2ca2695124bd4ae"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.23/hvn-2026.12.23-linux-amd64.tar.gz"
      sha256 "c03179f38d21c77cc9d80a7d232e1ff76d99aa630a5618d7fc503dd96920c57d"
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
