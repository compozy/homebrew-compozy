class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.9/compozy_darwin_arm64.tar.gz"
      sha256 "a9404ab00b785c7bd242f993c16cf78ea3f094f58decf6c3d60533b0a8349897"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.9/compozy_darwin_x86_64.tar.gz"
      sha256 "24d521ff5c291e2e6953e09918e9f48671ebb30527abf3543643e25170a23eb4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.9/compozy_linux_arm64.tar.gz"
      sha256 "97967a8c27a6eeea92442f5886d493245c0021d8002afa8fdf844d0f4c15ee97"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.9/compozy_linux_x86_64.tar.gz"
      sha256 "9380a8be42b448e2d12991fe846c2d101ef3fe5bb80573ad1117a5229654d64d"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
