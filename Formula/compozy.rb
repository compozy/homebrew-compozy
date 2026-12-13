class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.8/compozy_darwin_arm64.tar.gz"
      sha256 "cc28bb78509e8fc49da5aa602575c5827f910818c76a8ab9f925d8d93d0167f1"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.8/compozy_darwin_x86_64.tar.gz"
      sha256 "f4557ec314bed921610fcebd468401a923ff7a881b2ea2d982fa9bfb8bf40917"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.8/compozy_linux_arm64.tar.gz"
      sha256 "d82df307c628bc718bed504817cddabafc950a60f29d22a35bc140062d3631ad"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.8/compozy_linux_x86_64.tar.gz"
      sha256 "27ea8a97934ea744cdef6c01ef6769fd6c180aa9dbe6d82e4530846e8f8d94b6"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
