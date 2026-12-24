class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "390dea964ece1b34656a4aac4366b51410399d7be2520cf36c2b632fd95b54f2" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "b855245a1020c8524d9d95eab4b8784e9f693f654ff0e6cec862ccfc23ee51f7" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "2e4573a2c5f344f4c32a3ba61488dba126aaf6c2e1b178b9ed8e7b01370ba5ea" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "1b3cad9bb31eb8fbfb6a2f32c6b036903124853d6036d661ef45d6d5b070c27b" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.2015+515fccac4.tar.xz"
  version "0.18.0-dev.2015+515fccac4"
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
