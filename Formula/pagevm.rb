class Pagevm < Formula
  desc "Virtual Memory for LLMs — zero-chunk, zero-vector FM-Index knowledge engine"
  homepage "https://yichen11818.github.io/pagevm/"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yichen11818/pagevm/releases/download/v0.6.0/pagevm-macos-arm64.tar.gz"
      sha256 "c5226be7bf5cc1312cd9c32430457949f45ef79b11d7c45bc3a0b3c69b435005"
    else
      url "https://github.com/yichen11818/pagevm/releases/download/v0.6.0/pagevm-macos-x86_64.tar.gz"
      sha256 "d819cfaf7e0a834308502b021ccef7c622eec505244c16a3a06fd31afafbfd9c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yichen11818/pagevm/releases/download/v0.6.0/pagevm-linux-x86_64.tar.gz"
      sha256 "dee51df267aeb9e1f45739ffcab1fb213a46a38992844d1a82c7f95a6f4fc8e6"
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
