class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.15/compozy_darwin_arm64.tar.gz"
      sha256 "74edef1a04a134c8fb5838d1eda634be0ce07c6d2530eb56090bcfa4d62b71e7"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.15/compozy_darwin_x86_64.tar.gz"
      sha256 "6fba7418ca3631779d1c9001816074dbe0ffc7ebb49b04275256351ed25f0a8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.15/compozy_linux_arm64.tar.gz"
      sha256 "6b6eeef3773f23d78fcb745148eca3243ee233c5db2e2ddf8bb6c8207e4ec55b"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.15/compozy_linux_x86_64.tar.gz"
      sha256 "de783c348bd9b47b47570fcdff57e455d47b61dc4db2e43d6787d1d640226597"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
