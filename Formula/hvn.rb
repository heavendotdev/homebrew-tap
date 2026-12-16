class Hvn < Formula
  desc "Run Linux sandboxes on Heaven Runtime"
  homepage "https://runtime.heaven.dev/docs/cli"
  version "2026.12.16"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.16/hvn-2026.12.16-darwin-arm64.tar.gz"
      sha256 "ba7b3a3f4b7be8f8f41845b4935b8d27449cd9323ea6008451c6a88910b446f2"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.16/hvn-2026.12.16-darwin-amd64.tar.gz"
      sha256 "d52cd277895106c6a600396cc67f79210e3373ae88df3eefbbe23c352499efb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.16/hvn-2026.12.16-linux-arm64.tar.gz"
      sha256 "1aa41ccba64eea89f0a0e9362b7301900d8f236daa6b3768b122df07f6892609"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.16/hvn-2026.12.16-linux-amd64.tar.gz"
      sha256 "008cad035aab834bf44e66bb1beaa25493161fb9bdec00a1fbce6196b39d0791"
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
