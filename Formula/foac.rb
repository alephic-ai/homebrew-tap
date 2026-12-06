class Foac < Formula
  desc "Father Of All CLIs, one CLI for every service your agents touch"
  homepage "https://github.com/alephic-ai/foac"
  version "2.36.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/alephic-ai/foac/releases/download/v2.36.1/foac-aarch64-apple-darwin.tar.gz"
      sha256 "eedda1e64bd68fde70444d92403c5c1fc702d0a28c8201fbe297425de55ca375"
    end
    on_intel do
      url "https://github.com/alephic-ai/foac/releases/download/v2.36.1/foac-x86_64-apple-darwin.tar.gz"
      sha256 "1a8a1c784c5d1bb504915b049924a29281913e84afeb446ec4d205742f7a3608"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alephic-ai/foac/releases/download/v2.36.1/foac-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "179dae4fa3a3bb9f9c588a5e2128aaa56427d01ec2c32cb76a3cc0e180ad59b3"
    end
    on_intel do
      url "https://github.com/alephic-ai/foac/releases/download/v2.36.1/foac-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6cb27038d0053d1e92b2c39524a8357d78a3fe71acee942bb11073c9df7998cb"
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
