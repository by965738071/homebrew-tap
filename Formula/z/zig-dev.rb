class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "0a0e0889ca7e995885615fa7090b647be5354c0d6dacc10a7c3a941df886d31f" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "a5b993c26a618cfa07ff4412c3e8efb77ed04c49df7a601d39dc7dfe33fd17d5" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "15ad8e07036c67c4c64c6afb14970570e3113c04fd254e62bb78376102455df9" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "f7f902cd6873841851b6a4c9000892d6f6ab796225fcc9829cf4e5bee0c4195b" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1936+475c4cee8.tar.xz"
  version "0.18.0-dev.1936+475c4cee8"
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

  # Homebrew 安装后的 Cleaner 会无条件删除 Cellar 里的 .tbd 文件（cleaner.rb），
  # 而 zig 的 macOS libc 依赖 lib/libc/darwin/libSystem.tbd 才能链接系统库。
  skip_clean "lib/zig/libc/darwin"
end
