class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.11/compozy_darwin_arm64.tar.gz"
      sha256 "9d6d6b1074f061cbbe135d5d56b23bb1e1ab92ab927fea67e03bfe778d99abad"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.11/compozy_darwin_x86_64.tar.gz"
      sha256 "9fb6035bf10d14e4c2d484084b7e47baa2a2d652789850f3ac61fcb19c3f0e59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.11/compozy_linux_arm64.tar.gz"
      sha256 "f41435d6f5962734157da3f4c9b92453cff2ca2c81638377e70eeb55861561ed"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.11/compozy_linux_x86_64.tar.gz"
      sha256 "d9be0143422d9c2c9635c8d5b83c031a7c721cdc1abf60d987a81a3af79805a7"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
