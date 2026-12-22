class Pagevm < Formula
  desc "Virtual Memory for LLMs — zero-chunk, zero-vector FM-Index knowledge engine"
  homepage "https://yichen11818.github.io/pagevm/"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yichen11818/pagevm/releases/download/v0.8.0/pagevm-macos-arm64.tar.gz"
      sha256 "a7631ac8d59ac27ffbb690c931daa120f0a1f63aec8487a0aacda41253f0c094"
    else
      url "https://github.com/yichen11818/pagevm/releases/download/v0.8.0/pagevm-macos-x86_64.tar.gz"
      sha256 "6b57873f9adda85ef73e2a53623bac925dd74726febf5ff4f5a50c5b28057b5f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/yichen11818/pagevm/releases/download/v0.8.0/pagevm-linux-x86_64.tar.gz"
      sha256 "de136f3f282c8788c4012d7c50d929b5704f04e6c0f0d1c25a844fbb2dcabffe"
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
