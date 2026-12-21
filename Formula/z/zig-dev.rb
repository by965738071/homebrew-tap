class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "1ed7d19dd9fa3ebec6ebe138383abe6f0a6dccb0a57eaeb379311831c4113873" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "f5ef1f3d7faf6cbc1ed4a67585cf843bf20ac7415390559973ac77666950a7ce" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "9221bd0c88edbb4fab28dd47ed501219476708a2303eaba89986fad2e87039c0" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "eefacad09cd6aad9b7ff3a30ee07eca076a3a5c722a6474315d217bf10896d69" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1926+f34eb1057.tar.xz"
  version "0.18.0-dev.1926+f34eb1057"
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
