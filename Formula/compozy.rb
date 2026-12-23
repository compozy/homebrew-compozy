class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.16/compozy_darwin_arm64.tar.gz"
      sha256 "6a0dd5286417b9addd70b95074d2323111dd634f52fc2cd5ed7cf27cd956e3b8"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.16/compozy_darwin_x86_64.tar.gz"
      sha256 "e99e69f4f85b6ab77f286dfd56da6aa232c160ffe44125fe3b3e40942942301d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.16/compozy_linux_arm64.tar.gz"
      sha256 "b8410ee22a37f13df4722c91d8b74b074cf2b9d5fc9b28d973f2845643a97947"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.16/compozy_linux_x86_64.tar.gz"
      sha256 "a21148315674b40f9ae120458698f9f1c0b50f0ce71f1d0bef79d72a4d4d62da"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
