class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "dca3906afc3794e28d7da071c884abb54cbb98cacfb31948c4f904b5c2c0ee49" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "05d3de6ab527bf8624ac2ef78ad9d167c0e2552497a70844189f96c988912f01" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "0e0c5410bbf4bdc01db53d3e48c2089e255927434b8f3aedd22d936755dbf979" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "c4f71c05be4178627e8fac65d332b5a687d0da47ad40050c37e45829333b229b" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1708+99ab0934a.tar.xz"
  version "0.18.0-dev.1708+99ab0934a"
  license "MIT"

  livecheck do
    skip "Dynamic `url` and `sha256`"
  end

  depends_on macos: :big_sur # https://github.com/ziglang/zig/issues/13313

  uses_from_macos "ncurses" # needed by the prebuilt Linux tarball
  uses_from_macos "zlib"

  conflicts_with "zig", because: "both install a `zig` binary"

  def install
    bin.install "zig"
    lib.install "lib" => "zig"
  end
end
