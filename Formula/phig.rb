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
      url "https://github.com/phall1/phig/releases/download/v1.10.0/phig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "2e0ab557f601253320df69880b6c1c327de80f3ac97df1f6f59b3de48b4e62aa"
    else
      url "https://github.com/phall1/phig/releases/download/v1.10.0/phig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "c01f638a465441c5ac1ff83e7da82f8c0d1da660302c4793bc4d71a386572b16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/phig/releases/download/v1.10.0/phig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c5a23789c50880151749e68b5fdc959383267c0bd01b75f38f3a1db8d1a68d68"
    else
      url "https://github.com/phall1/phig/releases/download/v1.10.0/phig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0351d04c462b398ad9147ac4d6545862c2e3e454853fb19280313e090b11ab20"
    end
  end

  def install
    bin.install "phig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phig --version")
  end
end
