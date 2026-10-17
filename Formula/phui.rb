# Generated from tools/phui.json. Do not edit by hand.
class Phui < Formula
  desc "Terminal UI for GitHub pull requests, issues, diffs, and Actions"
  homepage "https://github.com/phall1/phui"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/phui/releases/download/v0.19.0/phui-darwin-arm64.tar.gz"
      sha256 "4cb68d505e98f48aee7cf54f8e49997a0b0043d1665adde8fe2e7d9f6588052c"
    else
      url "https://github.com/phall1/phui/releases/download/v0.19.0/phui-darwin-x64.tar.gz"
      sha256 "41b0be8b152670033dc227b1bf3153fbd8c1cfb5f0718d4d7e3929253ea80e97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/phall1/phui/releases/download/v0.19.0/phui-linux-arm64.tar.gz"
      sha256 "3793c7f83d63b124abbb59bfa67390860c92332392e067c4cf0759d76bcd0ed8"
    else
      url "https://github.com/phall1/phui/releases/download/v0.19.0/phui-linux-x64.tar.gz"
      sha256 "19c1c7bc1cd4351595fede31ada7cd1e27e10ce143181f71fd3a50955e0e8678"
    end
  end

  def install
    bin.install "phui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phui --version")
  end
end
