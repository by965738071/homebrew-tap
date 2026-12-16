class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "62684867c6eb43a3483b7f393c2faea62d8923c79a9e657f52f4ab0df3f05a33" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "65fca972b44aba327df7f2b91646223f1d5becd96db119132b6cad2ad6a65f66" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "a7d75a2bf7b9d7362de6c3b92390eed787a9462f67c400dcfeaf011dafdc7062" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "f1eaa8229eb741b4da7235fbf13fd5931939dcaac479f16a5105515e37cba377" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1829+2d368e17e.tar.xz"
  version "0.18.0-dev.1829+2d368e17e"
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
