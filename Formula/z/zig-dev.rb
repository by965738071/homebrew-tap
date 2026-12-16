class ZigDev < Formula
  os = "macos"

  arch = "x86_64"

  if OS.mac?
    if Hardware::CPU.intel?
      sha256 "2feab4a5cc61dfc6cff0cb64f125cbeb9c49edadbbae0191fd884741ff5d691b" # x86_64-macos
    else
      arch = "aarch64"
      sha256 "fab9bb7f0c8623ebfe3dd97e03ff7d89c68219f0e14a5a73a7cbd21f658290e3" # aarch64-macos
    end
  else
    os = "linux"
    if Hardware::CPU.intel?
      sha256 "0c2219a0950a9ab8207e3fd84e9846e76c766c3379ebd329a2e77e0c3c3ed97d" # x86_64-linux
    else
      arch = "aarch64"
      sha256 "4aa243934299e52a2deabe830ad4d8ca851447282cd2b569bb4b8e4fad1b567b" # aarch64-linux
    end
  end

  desc "Development build of the Zig programming language"
  homepage "https://ziglang.org/"
  url "https://ziglang.org/builds/zig-#{arch}-#{os}-0.18.0-dev.1825+77d07efe4.tar.xz"
  version "0.18.0-dev.1825+77d07efe4"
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
