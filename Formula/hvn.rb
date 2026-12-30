class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.30"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.30/hvn-2026.12.30-darwin-arm64.tar.gz"
      sha256 "7ddfbb7c2afbf07263c46720ea52da0b86d53ae2c79244d33b60694c8f00009d"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.30/hvn-2026.12.30-darwin-amd64.tar.gz"
      sha256 "44bb2607168d8fa01aa2ce3a22b056dd31f90bd416318e3c67032a1f941ed7e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.30/hvn-2026.12.30-linux-arm64.tar.gz"
      sha256 "62cf73fa37a5731d48d7683cbc3c0e6e527bad6409954c0e7020a79d73638aa6"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.30/hvn-2026.12.30-linux-amd64.tar.gz"
      sha256 "7183e3941636bf59a4f92ec1277372c83f96d533c58a56fa2bdf1f0ed50dd09b"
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
