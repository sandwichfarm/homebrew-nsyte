class Nsyte < Formula
  desc "Publish your site to nostr and blossom servers"
  homepage "https://github.com/sandwichfarm/nsyte"
  license "MIT"
  version "0.29.0"

  on_macos do
    on_arm do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-macos-arm64-#{version}"
      sha256 "b2fa1115513d8801577c7f72754b83105fa26b17c0e19e06c8c83532e21f1450"
    end
    on_intel do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-macos-x64-#{version}"
      sha256 "441cf860c5b0b67178cdb3e2d8f4dab5000bd39a0e44cf71ce2cffba8fdef107"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-linux-#{version}"
      sha256 "269a497b63ef4b6d0afd7fe301dfc6135cd563229013d0c118adaca354a5228e"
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
