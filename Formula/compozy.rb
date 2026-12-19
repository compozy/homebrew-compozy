class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.12/compozy_darwin_arm64.tar.gz"
      sha256 "d783fa41c066fc3347be0e61e53f4827f28341b7d49da24f9fd5c90b5e36c97d"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.12/compozy_darwin_x86_64.tar.gz"
      sha256 "33bb2493a374636f8f260fe6d2bccef7a74db2480560664fc8f946c9d282297a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.12/compozy_linux_arm64.tar.gz"
      sha256 "a96b40de471bf483c9e0971c988ce07370ccd4c06ef6e83aac3b5a360522bf2c"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.12/compozy_linux_x86_64.tar.gz"
      sha256 "0cb680bcce38ba1396a8e377556de15ed6aaa7981cd62feb80024670bfef3f6a"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
