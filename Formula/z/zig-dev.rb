class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "c1880a6cacf54dbccc67eb91ede192a5edfcbb0ecaa8c3bd856c8e82483b5a53" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "6e9e4bc20ab2680e8d334658aa641eba1498c5185adba846f64c747ca3ac31ca" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "261029d23b9fcfa9d8f5f6addac84b3527e76c539f2e5529ad001d42b0f027ab" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "68415489a70718a81cf1830f022ad12ac05403911a28c631be9adfdc04443417" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.2026+93ba569b8.tar.xz"
  version "0.18.0-dev.2026+93ba569b8"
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
