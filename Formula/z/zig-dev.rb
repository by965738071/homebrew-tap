class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "b1dae79afc5acca13b80bcc6881697516ed6c6c8d77ad3e6703d643a053445cf" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "df45655e27e9325414dd92cd07284c8b18f5871dbd3a7a68d71b6aa9e7475f4c" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "eaf1f8d49c57d9be16ff13c0d69225f54e7206227f5798a51703529f37f76acd" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "d605db985ca26e02eb4baf82ef777111ef58eef2cf809c97dc9c953e28895765" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1873+bcde4971f.tar.xz"
  version "0.18.0-dev.1873+bcde4971f"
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
