class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "4c9463d9d462b3e33fa999107ace496d7e08fc3dfc1f75dcf66c87de20956065" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "323970148ef3d889f1cfc685fe6089d1280fc8b9e501a6ef26ee2db3b615a2bf" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "ffbdd0d687b0b9b4b943741c6164b9ecd89282516a684cfeeea67f86848eaa3d" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "c19846f3de5dd3299434acfe3097c8de04452d97f0820a636a9d27a08a8344ba" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1851+6d8f45aa1.tar.xz"
  version "0.18.0-dev.1851+6d8f45aa1"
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
