class Vmrss < Formula
  desc "Inspect resident memory usage by process tree on macOS"
  homepage "https://github.com/Nsttt/vmrss-mac"
  version "0.1.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Nsttt/vmrss-mac/releases/download/v0.1.2/vmrss-v0.1.2-macos-arm64.tar.gz"
      sha256 "086620039a1e3777f0143b2e91aba9c2bb71257fcc96df1452695a233aeddd64"
    end

    on_intel do
      url "https://github.com/Nsttt/vmrss-mac/releases/download/v0.1.2/vmrss-v0.1.2-macos-x86_64.tar.gz"
      sha256 "2a0ab00d61191ecefce0c9e7f5b52e3ab7b12bd7a4e32a9b776f177542fcbfcc"
    end
  end

  def install
    bin.install "vmrss"
  end

  test do
    assert_match "total:", shell_output("#{bin}/vmrss #{Process.pid}")
  end
end
