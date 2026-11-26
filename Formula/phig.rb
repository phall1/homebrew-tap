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
      url "https://github.com/phall1/phig/releases/download/v1.8.0/phig-cli-aarch64-apple-darwin.tar.xz"
      sha256 "3995cb40785fb169ba3b521f9e55801b36f5cb9b17ff49e35064e1f79f4803f8"
    else
      url "https://github.com/phall1/phig/releases/download/v1.8.0/phig-cli-x86_64-apple-darwin.tar.xz"
      sha256 "8890672aa08d3ad90cdb2ea87d2cbd51dba8e417c8bea2d703aa05aabbf01f57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/phig/releases/download/v1.8.0/phig-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1e576b61431678da1d32969981c25630757634cb5c2d0b65237c0d7804fa2c7e"
    else
      url "https://github.com/phall1/phig/releases/download/v1.8.0/phig-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f085212d92343640bb7fa672b123ead41d1b259bc30a82d4d3240ce009bb7ae1"
    end
  end

  def install
    bin.install "phig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phig --version")
  end
end
