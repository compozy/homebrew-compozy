class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.0/compozy_darwin_arm64.tar.gz"
      sha256 "63abc391ee8c428c3afb633060849aef2da80af16794ba8da5b027f62ece6964"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.0/compozy_darwin_x86_64.tar.gz"
      sha256 "f62e8570021de12e6c7ee3ada9d9d9035cf10a650a19866698a3ffb7cb4a6d64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.0/compozy_linux_arm64.tar.gz"
      sha256 "1bbffb39a5cb9044047dbd8cbe81f3df06d339cfa5083bea15cde12ef28708f9"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.0/compozy_linux_x86_64.tar.gz"
      sha256 "95f7584a976336a5dbf5b3d6021af58b71388425e9255c626413fde3472e3a8c"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
