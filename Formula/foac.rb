class Foac < Formula
  desc "Father Of All CLIs, one CLI for every service your agents touch"
  homepage "https://github.com/alephic-ai/foac"
  version "2.37.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/alephic-ai/foac/releases/download/v2.37.0/foac-aarch64-apple-darwin.tar.gz"
      sha256 "01a6f97681c4b584f1e66122d403b967b3b736353538fafe92ab27d3b26e278f"
    end
    on_intel do
      url "https://github.com/alephic-ai/foac/releases/download/v2.37.0/foac-x86_64-apple-darwin.tar.gz"
      sha256 "cb8e8287a12a06229c4ff5fab403c315ddc2deaf7c354829e91db94f2f63d2b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alephic-ai/foac/releases/download/v2.37.0/foac-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3c869dfec1bdaa34b9144240c30911650b77995b927a8ac44dedb2db76059ab"
    end
    on_intel do
      url "https://github.com/alephic-ai/foac/releases/download/v2.37.0/foac-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07d378b31dc0e6e604ee7419e29dd3344de10c6afdb12a10a8444154bc8dcc1f"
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
