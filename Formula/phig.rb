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
      url "https://github.com/phall1/phig/releases/download/v2.0.0/phig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "7a84b853a91a7bbdae614ab728f07d854d56be043a421dd61a91c1b790434da6"
    else
      url "https://github.com/phall1/phig/releases/download/v2.0.0/phig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "f542a81b222f482d0a2baa663d09041993a68c7f08bdaa2b1476d6d3bfad680f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/phig/releases/download/v2.0.0/phig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1bf012cd745e106d41e65a5916a97d9023fa0fb594517ec0f612f8c98044d90f"
    else
      url "https://github.com/phall1/phig/releases/download/v2.0.0/phig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f81ea745bac92c1fc2b60fd2aad7fc81d2894c7160f88a4bfdf5c04c68a668c1"
    end
  end

  def install
    bin.install "phig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phig --version")
  end
end
