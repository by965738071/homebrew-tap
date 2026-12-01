class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "16fa30d64341c12f9ce46f2380f8a819835f0cd52e5361ecbe0f6006aa5aa779" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "e340da7b87154f9cbdcfb6c48329ebfce799493a2c2f87badbc355c5ae17a31e" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "979870e1bcd59d9a4d672d88c00727752b4ea2e552968b7009165ca07bd9f93f" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "af918f989ef398d5f4957c1559ba9ed7f1f31149cee57e728bf06c2a002852ef" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1345+048b3ec32.tar.xz"
  version "0.18.0-dev.1345+048b3ec32"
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
