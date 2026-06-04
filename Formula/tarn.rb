class Tarn < Formula
  desc "CLI-first API testing tool"
  homepage "https://github.com/NazarKalytiuk/tarn"
  version "0.14.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.14.1/tarn-darwin-arm64.tar.gz"
      sha256 "b7e6211071dfb6980f3a6b6dfa3c3fe6db465b6af46747b0ac12ab2e2e2d8565"
    else
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.14.1/tarn-darwin-amd64.tar.gz"
      sha256 "ebeeeb997533929d8e7300a4fa56b10a11fad09f9a7501543cc7b35779c01eb3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.14.1/tarn-linux-arm64.tar.gz"
      sha256 "01d3037ee89b629eb4dc5f9e0ea835ef85e069d018b4e3a3a7a9080f05905e79"
    else
      url "https://github.com/NazarKalytiuk/tarn/releases/download/v0.14.1/tarn-linux-amd64.tar.gz"
      sha256 "2929e8bc8a2c782617fb86a42e194ebfb60694af1c1dc342f2d86b00c0b38b3b"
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
