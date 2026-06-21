class Nsyte < Formula
  desc "Publish your site to nostr and blossom servers"
  homepage "https://github.com/sandwichfarm/nsyte"
  license "MIT"
  version "0.27.2"

  on_macos do
    on_arm do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-macos-arm64-#{version}"
      sha256 "03d1919a485c214ce3e528a66ec3b93a5ab47d6e743b9a3b1115b0ffa2a7741b"
    end
    on_intel do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-macos-x64-#{version}"
      sha256 "b7782d258c0478379c6604ec373a83a29dc4acc36dd68b603c95b7f3b9973872"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sandwichfarm/nsyte/releases/download/v#{version}/nsyte-linux-#{version}"
      sha256 "1c6fdf99a6e931e8c160a7093f5f679f83ec3021a1c01bcc6f3ead519b5397ed"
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
