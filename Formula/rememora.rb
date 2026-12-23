class Rememora < Formula
  desc "Persistent, cross-agent memory for AI coding assistants"
  homepage "https://github.com/Rememora/rememora"
  license "MIT"

  if OS.mac?
    url "https://github.com/Rememora/rememora/releases/download/v2.0.0/rememora-universal-apple-darwin.tar.gz"
    sha256 "e74a892a7c0097d54e0061fe1bc89682bc3e7a7c6cceed7f11bccea3e4cb1163"
  elsif OS.linux?
    url "https://github.com/Rememora/rememora/releases/download/v2.0.0/rememora-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c239a0c495d5ef9c0b533d94e5f4c7b5a93220c5fcd5520d692ec324504804ca"
  end

  def install
    bin.install "rememora"
  end

  def caveats
    <<~EOS
      To configure your AI agents to use rememora:
        rememora setup          # preview changes
        rememora setup --apply  # apply changes
    EOS
  end

  test do
    assert_match "rememora", shell_output("#{bin}/rememora --version")
  end
end
