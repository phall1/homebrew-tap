# Generated from tools/blackbird.json. Do not edit by hand.
class Blackbird < Formula
  desc "Durable local-first coordination for human and AI agent work"
  homepage "https://github.com/phall1/blackbird"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/blackbird/releases/download/v0.9.1/blackbird-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "4c9511322faec1d210e521eea06dd5ddd8e3e2436d7ae68ea437c58fde7b71c8"
    else
      odie "Blackbird currently requires Apple Silicon on macOS"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/blackbird/releases/download/v0.9.1/blackbird-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0546280d80e55d23064c9ec829d86e7ec2e24059ecda183de4719fdcf04740e6"
    else
      url "https://github.com/phall1/blackbird/releases/download/v0.9.1/blackbird-v0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cc64ce6f110d7fba82fd62d2457d55793f876cd910b9aac2a02b7ad06dcd4af"
    end
  end

  def install
    bin.install "blackbird"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blackbird --version")
  end
end
