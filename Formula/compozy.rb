class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.18/compozy_darwin_arm64.tar.gz"
      sha256 "4c5857381a5a3bb6f40e094f4e393c14332b88c5c8b490640dbc32830c9be120"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.18/compozy_darwin_x86_64.tar.gz"
      sha256 "d9a9a88891b6ba767e2094abb7c29e60a3b9c5a3b8f21a8f7ce932cb27e056b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.18/compozy_linux_arm64.tar.gz"
      sha256 "16bd03659ff3fceb1628d506202948a9711fec45c344f2e3549a966ac7c1130f"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.18/compozy_linux_x86_64.tar.gz"
      sha256 "13ef7a57797dcc115e5675b939adb7a822dae5dbcade377e4efcc5a78c5adc7d"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
