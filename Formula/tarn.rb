class Tarn < Formula
  desc "CLI-first API testing tool"
  homepage "https://github.com/NazarKalytiuk/tarn"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.16.0/tarn-darwin-arm64.tar.gz"
      sha256 "c4630736f8e8c5b9a7bc57bbc219298fa404cc6900ac26bf81329f5d490cad88"
    else
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.16.0/tarn-darwin-amd64.tar.gz"
      sha256 "4215d1000c7a6150328ed77f477baa33981182c51489c3a014b288c2e15d580f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.16.0/tarn-linux-arm64.tar.gz"
      sha256 "d2b4fa82990f7ceaaabcc1a8a1b6b4cf98e3db48f6cfe6f5940a7c665e44421e"
    else
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.16.0/tarn-linux-amd64.tar.gz"
      sha256 "6a2d28473a80197a00658cf0c86473cf8fadbfbd3af075888a93db4ab0449472"
    end
  end

  def install
    bin.install "tarn"
    bin.install "tarn-mcp"
    bin.install "tarn-lsp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarn --version")
  end
end
