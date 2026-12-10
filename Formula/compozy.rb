class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.5/compozy_darwin_arm64.tar.gz"
      sha256 "f9635ebab7d6a1fd49078eb2ad48c8326f68dcc7301760440584a94a0274f78d"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.5/compozy_darwin_x86_64.tar.gz"
      sha256 "069133376b659362bc7c7a9872feecb4a10ccf02627f2264e25eaa30bf2266f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.5/compozy_linux_arm64.tar.gz"
      sha256 "d735edda84d077494d9809ce966c1bd907479f4cd758d33905c97428e16f0ead"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.5/compozy_linux_x86_64.tar.gz"
      sha256 "6f2bcd1066120a7865945fc7e52461e5779c66390c2c9f68d365a03300d8fa93"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
