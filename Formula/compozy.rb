class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.17/compozy_darwin_arm64.tar.gz"
      sha256 "b28dea79ef9b53a6b79626c8d58668bbfd3029c718fde7081d1292f063a92ea5"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.17/compozy_darwin_x86_64.tar.gz"
      sha256 "43bfbaa53353f8cb7c42cf47dbf7d27562405faa49994c824027a7d1dd04efdc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.17/compozy_linux_arm64.tar.gz"
      sha256 "f3ab43b6ceb231a41fda4f6586e838ebc5b33d18033d67fb6937eed92e0c8d3e"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.17/compozy_linux_x86_64.tar.gz"
      sha256 "e02ae50dba9af84433a3f07a249b4aee7fdfde4573ff41574c883550733ca0ce"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
