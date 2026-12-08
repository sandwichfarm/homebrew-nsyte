class Nsyte < Formula
  desc "Publish your site to nostr and blossom servers"
  homepage "https://github.com/sandwichfarm/nsyte"
  license "MIT"
  version "0.29.2"

  on_macos do
    on_arm do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-macos-arm64-#{version}"
      sha256 "3432c55d5a08f52c2d4d92c52534798c5e922c40f3076b8324875c3bbcd1765d"
    end
    on_intel do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-macos-x64-#{version}"
      sha256 "de5a150a67085b8f76e943ba24c3835f7fba4cbfab3213255ac2bde77d7db8b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-linux-#{version}"
      sha256 "415599c314f02c02f8224dbccfc4ea9bba530ce9bd200e1331116f373ea0a42c"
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
