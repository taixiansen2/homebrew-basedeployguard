class Bdg < Formula
  desc "Base-first post-deployment checklist CLI"
  homepage "https://github.com/taixiansen2/basedeployguard"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/taixiansen2/basedeployguard/releases/download/v0.1.0/bdg-macos-aarch64.tar.gz"
      sha256 "d0564a019fff91a121247ae3ca853143e180ba0790690f6a615737352d68e5af"
    else
      odie "Prebuilt bdg binaries are not yet published for Intel macOS."
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/taixiansen2/basedeployguard/releases/download/v0.1.0/bdg-linux-x86_64.tar.gz"
      sha256 "ebe3f4725ac9d8d1019d62de089e586739542885b955f39e2ba96ee5fae8d1da"
    else
      odie "Prebuilt bdg binaries are not yet published for this Linux architecture."
    end
  end

  def install
    bin.install "bdg"
  end

  test do
    assert_match "Base Deploy Guard", shell_output("#{bin}/bdg --help")
  end
end
