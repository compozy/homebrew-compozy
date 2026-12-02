class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.2/compozy_darwin_arm64.tar.gz"
      sha256 "4857d79f546ba17d96d83a1faf13f79300fbd904cdc35a2cb429e26b92434b57"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.2/compozy_darwin_x86_64.tar.gz"
      sha256 "22019d4573447ea217ba3ef6b25a5cf6d33057455583622e82d6935e4d910553"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.2/compozy_linux_arm64.tar.gz"
      sha256 "ded802b4bf51d5a8f10230675725c7b709b7fd80a12c043ed23f3fc78615c25a"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.2/compozy_linux_x86_64.tar.gz"
      sha256 "419dc5195ca45faecc58e74e2fab5cc4e2597f21e747832d6ab3ee206a13c1e3"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
