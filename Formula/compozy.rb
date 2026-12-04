class Compozy < Formula
  desc "Create, automate, and supervise agent work"
  homepage "https://compozy.com"
  version "0.8.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.3/compozy_darwin_arm64.tar.gz"
      sha256 "a9d8925a1e227664a8d862170bd86426e595220524d4b99e4c49798b529e00a1"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.3/compozy_darwin_x86_64.tar.gz"
      sha256 "1ad5c8a67d29203cda9d2265520f9cfc9a18c83af5cbd8c409f93e6dbc6c5611"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/compozy/compozy/releases/download/v0.8.3/compozy_linux_arm64.tar.gz"
      sha256 "43ea476b229958d5c2817357fda4f92f175734a974fe53a2cf6398db12449a60"
    else
      url "https://github.com/compozy/compozy/releases/download/v0.8.3/compozy_linux_x86_64.tar.gz"
      sha256 "da778fbb4da56a9b4658af763c4f2b58affab958db1d14afebd7ecf38de2bd94"
    end
  end

  def install
    bin.install "compozy"
  end

  test do
    system "#{bin}/compozy", "version"
  end
end
