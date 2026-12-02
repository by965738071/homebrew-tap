class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "3052753710fc7418f23ce82f9ad38b54ee94baedc89359b33c637323a84da180" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "903c9254c4e4420f61db1926333c7ff5465b6c56bc3d22f97fdea4f0c051a47a" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "8bd02751b6c4d77e77cc49936162d5cd6786204fb389b470745e0055295a60af" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "0c5ba688f20b6ce502f783685b8351e73da6a44ef74e7cda29da8f5ae21932c4" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1373+7d78b5fb5.tar.xz"
  version "0.18.0-dev.1373+7d78b5fb5"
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
