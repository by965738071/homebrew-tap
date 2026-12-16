class ZlsDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "72168e8284e262b009386fcf5b6ccd04542fb6e81046f84371f26c86491d6713" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "0ddec49bb41b930dabd80c1aa643074ad2ca48413421e823467c820e5c516f78" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "5c26415ba441e5e97d48c69b549a096cd621c908c3291459dbdc254f5835b27f" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "f5a2f22fb41674abbc7313db1e23e898093a78d0b65765527821cd5178b171f7" # aarch64-linux
    end
  end

  desc "Development build of the ZLS language server for Zig"
  homepage "https://zigtools.org/zls/"
  url "https://builds.zigtools.org/zls-#{arch}-#{os}-0.18.0-dev.79+ceb8d3f6.tar.xz"
  version "0.18.0-dev.79+ceb8d3f6"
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
