class Tarn < Formula
  desc "CLI-first API testing tool"
  homepage "https://github.com/NazarKalytiuk/tarn"
  version "0.13.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.13.1/tarn-darwin-arm64.tar.gz"
      sha256 "a7c996545c7f684b64235ccf97095fe9a24e3959286a7af740e03f535aeedddf"
    else
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.13.1/tarn-darwin-amd64.tar.gz"
      sha256 "593260d4401ac7c1e91af6b94c03a503c68e86865418f0777c0473ece4b4bfc1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.13.1/tarn-linux-arm64.tar.gz"
      sha256 "d4fe751d4fa50a49825095094bfde553f68a784714de113689a29eab6a4b6cc2"
    else
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.13.1/tarn-linux-amd64.tar.gz"
      sha256 "4717d5c6cc4433355f0a510b054bd946ac826d5b3bf96a28abc462afa0b38182"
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
