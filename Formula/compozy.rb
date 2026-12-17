class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.10/compozy_darwin_arm64.tar.gz"
      sha256 "2edf6eeaf0852b1cabcc868fdd0ffed1021a4a0246732886cb07bc06e06dca33"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.10/compozy_darwin_x86_64.tar.gz"
      sha256 "258bfd8c2508303294042f9c9b94be9a619267bfc4aa626a160aea5c3a722a1c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.10/compozy_linux_arm64.tar.gz"
      sha256 "fa99ca1a1795794e8573147d9597ca66797b84e92dca84d169b173d0ab09cc9f"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.10/compozy_linux_x86_64.tar.gz"
      sha256 "f3184eddaad9602d362bda80432386c4a9950a42657121149c86fb83521a7ec8"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
