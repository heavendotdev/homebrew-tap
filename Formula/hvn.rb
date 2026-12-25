class Hvn < Formula
  desc "Run Linux sandboxes on Heaven"
  homepage "https://heaven.dev/docs/cli"
  version "2026.12.24"

  on_macos do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.24/hvn-2026.12.24-darwin-arm64.tar.gz"
      sha256 "1e7b776174a4a7494ff1e0559f76fe253ea8cbde8749198a5aa0351d17f54748"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.24/hvn-2026.12.24-darwin-amd64.tar.gz"
      sha256 "4ad61f01436b3377ae36b322aa9fdc00490889cec970233cacb4b01088938046"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.24/hvn-2026.12.24-linux-arm64.tar.gz"
      sha256 "1144be3d1dc717fbee7fc5bed752dadd7e504c818168623a267f9e61197599a1"
    end
    on_intel do
      url "https://github.com/heavendotdev/homebrew-tap/releases/download/v2026.12.24/hvn-2026.12.24-linux-amd64.tar.gz"
      sha256 "ef40462b20ed833988d3a17ec6589b79ce240ca14eadf742f308abdcf7550271"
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
