class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.23/compozy_darwin_arm64.tar.gz"
      sha256 "ad34b452db6a11a7261df791acf204078b15117acc4278074dd65456140e2af4"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.23/compozy_darwin_x86_64.tar.gz"
      sha256 "f7e34bdcf4bbfc0b3c986a1e53c1bb6a7a0b87a2da07fc584da87f43a5a3cfed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.23/compozy_linux_arm64.tar.gz"
      sha256 "7822c1fd2cf3d7aee5e7aae9319eafe1bbbcb80fc0cae49ddf621d0e6b59efc7"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.23/compozy_linux_x86_64.tar.gz"
      sha256 "d12062276d7debfa2a562670a03226c93f53457668a0723a484548d08ec806d4"
    end
  end

  def install
    bin.install "compozy"
    generate_completions_from_executable(bin/"compozy", "completion")
  end

  def caveats
    "After an upgrade, run compozy daemon restart to use the installed version."
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
