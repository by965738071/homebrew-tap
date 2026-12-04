class ZlsDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "14b9cf78f28c619882a2e68865b6575d9d2f195f846f75d948e7a4e955993c81" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "7b388274a1d70ba6c6a842b907a8594aa3730091d90a19cce77d652ad9427a73" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "737d6a993b9c93069edb5549d01ff41d5bcdf6c15336924136d201f9d8af9ae8" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "210a3021d19d5e2451fe458ac8c94253092bc80ecaf607f7a09b3d813e26853e" # aarch64-linux
    end
  end

  desc "Development build of the ZLS language server for Zig"
  homepage "https://zigtools.org/zls/"
  url "https://builds.zigtools.org/zls-#{arch}-#{os}-0.18.0-dev.74+98e5889b.tar.xz"
  version "0.18.0-dev.74+98e5889b"
  license "MIT"

  livecheck do
    skip "Dynamic `url` and `sha256`"
  end

  depends_on "zig-dev"

  conflicts_with "zls", because: "both install a `zls` binary"

  def install
    bin.install "zls"
  end
end
