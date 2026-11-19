# Generated from tools/phig.json. Do not edit by hand.
class Phig < Formula
  desc "Fast, focused terminal Git history and diff browser"
  homepage "https://github.com/phall1/phig"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/phig/releases/download/v1.7.0/phig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "908b21ffd03abfcf383653fc4c26cb6d396d1c99c1859845b738e37edfdea931"
    else
      url "https://github.com/phall1/phig/releases/download/v1.7.0/phig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "dab6b0f65256bab5d53662335e43ce85af89e7528069ead248a148a849c4e6a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/phig/releases/download/v1.7.0/phig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "339204ba5f6c3a10cff3f16f10fa20d7b1828bdf1826440a8ac8c57727547c27"
    else
      url "https://github.com/phall1/phig/releases/download/v1.7.0/phig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ecb2abe37ec7ef0b21f2ddfc9fd133a06e95eb6fc2619b049bc7df0d450fe5ba"
    end
  end

  def install
    bin.install "phig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phig --version")
  end
end
