class Pagevm < Formula
  desc "Virtual Memory for LLMs — zero-chunk, zero-vector FM-Index knowledge engine"
  homepage "https://yichen11818.github.io/pagevm/"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yichen11818/pagevm/releases/download/v0.7.0/pagevm-macos-arm64.tar.gz"
      sha256 "058568b8a3b69a320565139d90c0d7d6c9fd543105d5f8b99fde60a9f61d52c5"
    else
      url "https://github.com/yichen11818/pagevm/releases/download/v0.7.0/pagevm-macos-x86_64.tar.gz"
      sha256 "4748de7de263c7d124a70de51a84aa3e82f9c7b2bd824e95b576cd2c854a5a0c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yichen11818/pagevm/releases/download/v0.7.0/pagevm-linux-x86_64.tar.gz"
      sha256 "fe4f95996f77314e586e8e6dd42a55663e617ca43797a8b1018dd8e5486a0bd4"
    end
  end

  def install
    bin.install "pagevm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pagevm --version")
    (testpath/"kb/hello.md").write("# Spec\nToken TTL is 15 minutes.\n")
    system bin/"pagevm", "--store", testpath/".pagevm", "index", testpath/"kb"
    out = shell_output("#{bin}/pagevm --store #{testpath}/.pagevm count '15 minutes' --json")
    assert_match '"count": 1', out
  end
end
