class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "26b3f543eed026f71efb46b9c669ed0b7c27862af63e5ced650e4b349f73f2a0" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "cedadc089529cd87f3c52cfa6aeb27229f9bf62c5675c7416487c0c2a932b4ee" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "0f309cc4209ec23d27da5755a187d77eee889c3c38eab9f3e30922d71e494c34" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "22fcb8a76e92bc39a5b4e60d36b3e4aa46a4c257161ac85abb93ae08ff05f7af" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1385+f20d3fbca.tar.xz"
  version "0.18.0-dev.1385+f20d3fbca"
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
