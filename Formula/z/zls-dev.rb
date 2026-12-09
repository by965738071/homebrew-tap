class ZlsDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "00d2eaf1b7109c833a288bd8dc2b9f36dee41361510fd1adde95fc3f4e8cb40b" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "ce32314bcb5b10d04e7e5dd4a069ee50acb274cd658768a7edc2455d7443408f" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "b919b35c326dda8368d8e47be69ba28087caac383c32b63afaa8f3f794724ec5" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "73fbd74a54ddf84323b72ee5f39a8769ea9ba2dbb23288b6c438af0c6be7f770" # aarch64-linux
    end
  end

  desc "Development build of the ZLS language server for Zig"
  homepage "https://zigtools.org/zls/"
  url "https://builds.zigtools.org/zls-#{arch}-#{os}-0.18.0-dev.78+d063b84f.tar.xz"
  version "0.18.0-dev.78+d063b84f"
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
