class Eh < Formula
  desc "Pick a coding harness, pick a model provider, go"
  homepage "https://github.com/alephic-ai/exquisite-harness"
  version "0.22.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alephic-ai/exquisite-harness/releases/download/eh-v0.22.2/eh-darwin-arm64"
      sha256 "7d34f8bc708c53868166adcf2115690e5102cde99a79dad24f173c049b5b41ab"
    end
    on_intel do
      url "https://github.com/alephic-ai/exquisite-harness/releases/download/eh-v0.22.2/eh-darwin-x64"
      sha256 "10b6db89477951c6cb2e38822ebbe62231d300e0fdc2c6e709281c2114c6ed0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alephic-ai/exquisite-harness/releases/download/eh-v0.22.2/eh-linux-arm64"
      sha256 "a83bfaf910596f3123d7148cac7d4f5c1b503eee2366805aff979e80b734b06e"
    end
    on_intel do
      url "https://github.com/alephic-ai/exquisite-harness/releases/download/eh-v0.22.2/eh-linux-x64"
      sha256 "26a1c68e9025ff4945caffbbfa3ed2e1ab00b17f65c2c84db03331963010214b"
    end
  end

  # The assets are bare binaries, not archives, so Homebrew stages
  # the single downloaded file under its own name.
  def install
    bin.install Dir["eh-*"].first => "eh"
  end

  def caveats
    "Use 'brew upgrade eh', not 'eh update': the next brew upgrade overwrites a self-replaced binary."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eh --version")
  end
end
