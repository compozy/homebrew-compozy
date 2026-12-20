class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.13/compozy_darwin_arm64.tar.gz"
      sha256 "24c087e5494e85e1ee46f3249652832dd0ca55ac6ed0d1c960137e37490547a3"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.13/compozy_darwin_x86_64.tar.gz"
      sha256 "5ea16b3d4c8d30e8552d9e673111e3cfe3a5d04ddcb804b26034891a9c98f4a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.13/compozy_linux_arm64.tar.gz"
      sha256 "85ab551760d1363b81f7cf1ed2beda60bab8a048d168b6523493fd057e954dd3"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.13/compozy_linux_x86_64.tar.gz"
      sha256 "d434badd0596a7ff9a83b6c7810d939fe0bd61f6a655f08243e76a77da62c7aa"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
