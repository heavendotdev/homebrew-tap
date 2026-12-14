class Hvn < Formula
  desc "Run Linux sandboxes on Heaven Runtime"
  homepage "https://runtime.heaven.dev/docs/cli"
  version "2026.12.14.1"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.14.1/hvn-2026.12.14.1-darwin-arm64.tar.gz"
      sha256 "c9af052e896cf44c28c2fb8f04a80bcde73cc4d7a734be329b9f7b3941e45ecc"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.14.1/hvn-2026.12.14.1-darwin-amd64.tar.gz"
      sha256 "9eed5d42fad18d335b5ba30011a19082183893a831831864ee6c40af167fc786"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.14.1/hvn-2026.12.14.1-linux-arm64.tar.gz"
      sha256 "ac485ec0108f7b70b8aad027464c03966c43c90cfdd98a092cac1c9478b8a30a"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.14.1/hvn-2026.12.14.1-linux-amd64.tar.gz"
      sha256 "5de5a8e8756bf339dad6da383666387deca3c489e60c05b169dc906a44331630"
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
