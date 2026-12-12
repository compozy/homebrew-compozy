class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.7/compozy_darwin_arm64.tar.gz"
      sha256 "add0e6dc690949ebabad7534047275f26f7c886ca88b9765d57125a5f5961be4"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.7/compozy_darwin_x86_64.tar.gz"
      sha256 "c43f113dcabc2f5564d388d23d267ec8cc259bb6dc1b08eb6534f3b50191a495"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.7/compozy_linux_arm64.tar.gz"
      sha256 "60060a862cee3ada512b16399c4a9a0496604be5212e806e645b952b1a913021"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.7/compozy_linux_x86_64.tar.gz"
      sha256 "5c638b9727bed442747f67284b452a670ac463cd2dd1d8f4919b2258bf14f2eb"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
