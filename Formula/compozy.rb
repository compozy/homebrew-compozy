class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.6/compozy_darwin_arm64.tar.gz"
      sha256 "f93a31c1c368e51960e3ab6e7fc6d0f9276a8841e91bc132ccdc397b3d1e447e"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.6/compozy_darwin_x86_64.tar.gz"
      sha256 "4dc61e0c5527c3960e13973249644ce5963ac5a606458eb1305d933be1e916af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.6/compozy_linux_arm64.tar.gz"
      sha256 "edc68245a516a72fc12b5c76c8fc4fc25123c78ce44f7e05e4f1ef8ca1c17d5b"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.6/compozy_linux_x86_64.tar.gz"
      sha256 "8bcb8a26d9f97a20fbf79e5821c4ae15e633f38d161b96bc849ca621aaadacba"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
