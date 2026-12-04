class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "588fdfc1a7d5cc45369de27c3ec45a534a1598d4c445d0eda1d4f98073588f24" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "a0b4c2ae5e04844563f05b4b1aa1a03392704fc2e1c719aea8fe774f6f085409" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "60a68dffb30c893a62182220e084cc6b06afe52090c4922ba9f39a9625adbb52" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "3aa57deb0c56c6756e1f4e09e3bbd2ef8b714b52085753bfef58953589208fed" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1399+c621b773a.tar.xz"
  version "0.18.0-dev.1399+c621b773a"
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
