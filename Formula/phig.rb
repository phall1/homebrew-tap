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
      url "https://github.com/phall1/phig/releases/download/v1.9.0/phig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "0f3bfe09897159e616622068231369cd0755ea50861c14fbf93dac59ce586a22"
    else
      url "https://github.com/phall1/phig/releases/download/v1.9.0/phig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "203168c7b80cce1241c8f117be9986c492048af8a5273990c7776d7bfd8f8b03"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/phig/releases/download/v1.9.0/phig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c7fd446dcaec3a42007335db9e52ff566dec2fd7bc25a65cf0f8a5fbce49997f"
    else
      url "https://github.com/phall1/phig/releases/download/v1.9.0/phig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "07540625214c4e361b65dbb429b378ebf741b8f0e74b2bbe4ee25f0e423dd867"
    end
  end

  def install
    bin.install "phig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phig --version")
  end
end
