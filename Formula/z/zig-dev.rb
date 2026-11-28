class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "f687f2d0cd13002e6fb42f40cfb69189b181e93058f96d049070dda2c29ddf7e" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "d76794d6a1fdaca1c7b4dacc640a14ff54adcdf8636e9f7f13ba056653ae61ae" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "b25ebc8e9ab68256968f8cf152116cd7549abc7bf8222a1ba53b0e408bc14598" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "9e40d99998bc9087e6424906519cb3ccd65e1ee3e7e977b0087da53da0d932b4" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1335+e73250965.tar.xz"
  version "0.18.0-dev.1335+e73250965"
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
