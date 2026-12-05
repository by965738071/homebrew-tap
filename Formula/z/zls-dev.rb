class ZlsDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "b45468bf2d0f054b00c348a860238bd3f6d9c723be25d3c44a202e78f5b046e7" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "d8f17862f198c0b3af2c921e456ee7c291eb4d03a1267c8de40e418dc606614d" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "4e51c429a0c63187a95b0e91426ba5d86e89fa1b87bfafd240f29a6548bb9cc5" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "f516bc472bfdfde7cd1ef9b3017a539c96e922be82dfd2bcfc152f589328ec33" # aarch64-linux
    end
  end

  desc "Development build of the ZLS language server for Zig"
  homepage "https://zigtools.org/zls/"
  url "https://builds.zigtools.org/zls-#{arch}-#{os}-0.18.0-dev.75+3f560ac2.tar.xz"
  version "0.18.0-dev.75+3f560ac2"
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
