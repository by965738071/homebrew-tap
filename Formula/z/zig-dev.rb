class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "efda34645990380a40e23c48e2582682999a6b77694ecfe27da05cc930a128eb" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "9238f41be437cedf9c18593529aa79c45a1f80db488364e92bff8587024aeb11" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "224079cf8d2c02a70c4a78f4424db84b425d057f1a6c2bc82deb387f25983abf" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "53b3906024dd4dba56fd06058b811e9e47aefecc7934d3f56a9de6345c7498ce" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1452+1261d08ff.tar.xz"
  version "0.18.0-dev.1452+1261d08ff"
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
