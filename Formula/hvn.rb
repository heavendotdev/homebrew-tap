class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.27"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.27/hvn-2026.12.27-darwin-arm64.tar.gz"
      sha256 "4155f3b0a2da4704d877b776a0528c7276953aa7c2ac8598d780f18ab83ca3a6"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.27/hvn-2026.12.27-darwin-amd64.tar.gz"
      sha256 "b826ffc2f25252fecb5fd179c144c3d92aedda4163624cbb64f93e948c4d2c13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.27/hvn-2026.12.27-linux-arm64.tar.gz"
      sha256 "14f50523b9baf2f8f5943252ee9a626fcc4667c019dc52250bb91fc0c3bd49c3"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.27/hvn-2026.12.27-linux-amd64.tar.gz"
      sha256 "c0e17f384c91312985cbf0facdab5e4377fb56f466c05e9b31878d794439b5c2"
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
