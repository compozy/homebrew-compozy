class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.4/compozy_darwin_arm64.tar.gz"
      sha256 "735005be44919005b794d4c1775cbbc55b03395ff2023efb21374b6a8990c8f3"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.4/compozy_darwin_x86_64.tar.gz"
      sha256 "ae8209039cf04d84cb32a079a2d1f3d1e0ec38551551a23600891fb133b6cb4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.4/compozy_linux_arm64.tar.gz"
      sha256 "c8abd493faaa41eb723cab9b972dd3999da6978900da2d19a7cf67165545afd0"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.4/compozy_linux_x86_64.tar.gz"
      sha256 "47948585daaa0ed7f9d1d531bbb883be09022142b7b4dcb10ffdf45091701dee"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
