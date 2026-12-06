class Foac < Formula
  desc "Father Of All CLIs, one CLI for every service your agents touch"
  homepage "https://github.com/alephic-ai/foac"
  version "2.37.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/alephic-ai/foac/releases/download/v2.37.1/foac-aarch64-apple-darwin.tar.gz"
      sha256 "684cc9422f0d3c7c0c261ce8fc1730d7e8732bbca0ce7bfb8184580cc448e6e0"
    end
    on_intel do
      url "https://github.com/alephic-ai/foac/releases/download/v2.37.1/foac-x86_64-apple-darwin.tar.gz"
      sha256 "c64f060b55b3fcebd504392a4262ae5d7026497456352283bba62e6ea2fc7b70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alephic-ai/foac/releases/download/v2.37.1/foac-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b99bc8a8282a714f83b9c44ba5689bfe8e3fa166bb868f9637f342102d8ac160"
    end
    on_intel do
      url "https://github.com/alephic-ai/foac/releases/download/v2.37.1/foac-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4fe7edda2fcf56496b0aa3e078022d3fcfd5a9a953054957c0577497ef38fd4"
    end
  end

  def install
    bin.install "foac"
  end

  def caveats
    "Use 'brew upgrade foac', not 'foac update': the next brew upgrade overwrites a self-replaced binary."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/foac version")
  end
end
