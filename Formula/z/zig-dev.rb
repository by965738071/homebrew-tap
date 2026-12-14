class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "10ba990a3721105970c5f2502f2992a79a0b6cd9deacf5ddf681f6725e920c95" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "5841058cdc627acc6e37ea0ba20e1bea92a6b8d80a9d532724fdc4810a92e327" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "05e6f900c88475a55278cbea1bd8c561109845a7a1e506b9657796374024df30" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "e8b56a3196ae3ee09fc617dd9b6e981c91ee8d03ef67c96d5162729feaefaba7" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1813+f034c7617.tar.xz"
  version "0.18.0-dev.1813+f034c7617"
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
