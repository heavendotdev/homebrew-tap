class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2027.1.2"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2027.1.2/hvn-2027.1.2-darwin-arm64.tar.gz"
      sha256 "83879e581bc27187fb196a4e619a585a131cf3db336dd921eb0f58f1e00a8cf2"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2027.1.2/hvn-2027.1.2-darwin-amd64.tar.gz"
      sha256 "30425637a43583d72ed7903e59b560adb4ce4f19a2b4872c31169d291d334f8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2027.1.2/hvn-2027.1.2-linux-arm64.tar.gz"
      sha256 "8f5fe1cd5241191ecd9b546cce5ec1ba08e2eb5e3dce7422e5e8556e3a10ef02"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2027.1.2/hvn-2027.1.2-linux-amd64.tar.gz"
      sha256 "360d7d25a682f5aaf6da8e3361152b63095ea084006611185e0a92a617b3fcf4"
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
