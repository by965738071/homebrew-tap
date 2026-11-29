class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "14210a87de72d189edca336a9ce641852377764674e2412ea129249c5422b502" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "bbd1273b44cb97c4d92313d557363effefa6f2fdcb13d5f7c6f796e363f969a6" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "217f21dae5b41583e2163389d58f963c60e89e868826bfe97e429fd5d7539239" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "857f6dd045bfc354077b799f8a219614d082cae4d46592bfc7f1935da32d23a1" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1339+1ca205940.tar.xz"
  version "0.18.0-dev.1339+1ca205940"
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
