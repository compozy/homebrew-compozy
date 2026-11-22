class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.7.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.7.8/compozy_darwin_arm64.tar.gz"
      sha256 "20c8dca4bffc5e0301788aa9c7a3867d8a3143013b8e4e9b2c1ad4bd6a675956"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.7.8/compozy_darwin_x86_64.tar.gz"
      sha256 "b3db66c44fbfa8b0bb0e580b2de4aea7336c0006b4be967b0d6373afde40cb39"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.7.8/compozy_linux_arm64.tar.gz"
      sha256 "34e309e171b89fbe66e43b243e0631d5122eea7f112db01cd29eea560b0dbd5c"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.7.8/compozy_linux_x86_64.tar.gz"
      sha256 "b0c515b66d90c6562fad58a4450fffe5fdb7d9e53aa077b5ed9956976a994c8a"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
