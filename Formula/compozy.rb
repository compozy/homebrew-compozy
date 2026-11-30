class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.1/compozy_darwin_arm64.tar.gz"
      sha256 "f7405cf8edbe5eda2c0721dd5bda7a94f82f9fa2238d5747edbb4ff2939f80be"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.1/compozy_darwin_x86_64.tar.gz"
      sha256 "ebd0115a56f4b28a3fa9503972bb1930a376f3d0ce699b00bb8aca0524bb7b99"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.1/compozy_linux_arm64.tar.gz"
      sha256 "0004f90acb709847f74aeec9f3b2481e828c16c80a1f3e5bf1201ecd32a4ec94"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.1/compozy_linux_x86_64.tar.gz"
      sha256 "cdd64fbc22a25537a466d8bf68f2dc9a2839366e72e38612017672c36d7f448b"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
