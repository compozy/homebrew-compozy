class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.19/compozy_darwin_arm64.tar.gz"
      sha256 "7fa113a2090ae430272b38da0ea36614ec9d71be943198f8707520771c7cbbb4"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.19/compozy_darwin_x86_64.tar.gz"
      sha256 "e0adf509478cc9e7c7d2425af66b9a3ab94bbdaa5495f980f59095c103cf4614"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.19/compozy_linux_arm64.tar.gz"
      sha256 "50b847b3f05b2ef2fd5e6f63ad39ba3a671a30290cbac8d93fa4448ae681d432"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.19/compozy_linux_x86_64.tar.gz"
      sha256 "7f7e35c251135ebb8ccefd9794a2635fa30cc40d0e82e1e400f77e0134ac8da6"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
