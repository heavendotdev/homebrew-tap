class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.18"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.18/hvn-2026.12.18-darwin-arm64.tar.gz"
      sha256 "fceca7992c5012910e3be96263f5ab75d1c3e8e809d20804166647269d6d3e9c"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.18/hvn-2026.12.18-darwin-amd64.tar.gz"
      sha256 "62390a9df4d999dad2ea71ffb1d5d48264bde3d2601d70ec17a7500f990ce19b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.18/hvn-2026.12.18-linux-arm64.tar.gz"
      sha256 "4367ffbc847b682163a7962ea5574fb0481078700f959d7f72fefd004441cc6d"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.18/hvn-2026.12.18-linux-amd64.tar.gz"
      sha256 "e283bccdca364173e109a953c6ddab496e012950e1ea1627ea3172eb6b428380"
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
