class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.14/compozy_darwin_arm64.tar.gz"
      sha256 "2dec79675ac68cc3e2a4034d622253675358dd955e37c63b8ca5e11fd5460f36"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.14/compozy_darwin_x86_64.tar.gz"
      sha256 "51a0c8034ca17fb46cb1fae06ced7280b718b7b806e764456870da2def1d2064"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.14/compozy_linux_arm64.tar.gz"
      sha256 "b9f75b49ad9ebde8f451f56f86b0858995576cb8a9f517f177a50e9f69d58f08"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.14/compozy_linux_x86_64.tar.gz"
      sha256 "d84d328922d3cdc704e9681a34a25e1b831eb718c49defa2debe9b1851de255c"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
