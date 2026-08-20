class Nsyte < Formula
  desc "Publish your site to nostr and blossom servers"
  homepage "https://github.com/sandwichfarm/nsyte"
  license "MIT"
  version "0.28.0"

  on_macos do
    on_arm do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-macos-arm64-#{version}"
      sha256 "13cffc54a954001a1f74341791b10a9f40b6f4f2a780c9c4b267e8de49200f4c"
    end
    on_intel do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-macos-x64-#{version}"
      sha256 "b8c3445ab30192e08add5ecbc2940302146f1171268ac5d6528540d2257489d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-linux-#{version}"
      sha256 "64faa5afcccea323c0dd61bd40d5ec9e6eac2952e75fa3c2e3fb668399047090"
    end
    # on_arm: Linux aarch64 binary not yet built - pending release.yml aarch64 build step
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "nsyte-macos-arm64-#{version}" => "nsyte"
    elsif OS.mac?
      bin.install "nsyte-macos-x64-#{version}" => "nsyte"
    elsif Hardware::CPU.intel?
      bin.install "nsyte-linux-#{version}" => "nsyte"
    else
      odie "No prebuilt binary for this platform. See https://github.com/sandwichfarm/nsyte"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nsyte --version")
  end
end
