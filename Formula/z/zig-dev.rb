class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "87c18ba597224e0103f4c16e95bb8d8922f9bfb2a8b9aa9fb0f98b718c433414" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "15fb2559fd3b91c0b25c1d19dcc31722806b575de7165896982ff6893e79e006" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "85804291da6f27f8bdf3013e3c411fb919415092c78a5a0910f756cb02c7a90e" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "708dd2aceff4bdf84d61c89c93236af3c2cc50c21ebe250b5ec937b387840ce6" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1831+81d360e8c.tar.xz"
  version "0.18.0-dev.1831+81d360e8c"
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
