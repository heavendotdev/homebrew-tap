class Hvn < Formula
  desc "Run Linux sandboxes on Heaven Runtime"
  homepage "https://runtime.heaven.dev/docs/cli"
  version "2026.12.14"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.14/hvn-2026.12.14-darwin-arm64.tar.gz"
      sha256 "5849d5a061b5ecfb6687b5919debaff96dcdadf5285c39794b32b596d0639135"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.14/hvn-2026.12.14-darwin-amd64.tar.gz"
      sha256 "1f4474bbf5566c765b282f54577de17c4669fbe481db587e7d4d614e4a615519"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.14/hvn-2026.12.14-linux-arm64.tar.gz"
      sha256 "597e833f7cf7479526686cb7bb78bf83b1daa3429b410b02c82faf8d328cf689"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.14/hvn-2026.12.14-linux-amd64.tar.gz"
      sha256 "89753b7427c08bfde8e7e852717dce6eeac9c48c2f59dd395d4933401e64d372"
    end
  end

  def install
    bin.install "hvn"
  end

  test do
    assert_match "hvn #{version}", shell_output("#{bin}/hvn --version")
    assert_match "--size", shell_output("#{bin}/hvn sandbox create --help")
  end
end
