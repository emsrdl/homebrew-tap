class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.2.0/dots-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "1fe10ed7f02d06e713c744dee20a3113b8f620893beba5dbcf91c13de197af29"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.2.0/dots-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "23ac357441fe199c90f3d09bf785dc60a5adcaad788f08b81e8a03428036dd43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.2.0/dots-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a2e0392e7deff1bb806426a3db8a9f88aef8d93cd4e46f753074d9dfd26a6228"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.2.0/dots-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f206659e1e206480b34183059efc59b1f355c6e1e8d1dc741f2be20989d5039"
    end
  end

  def install
    bin.install "dots"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dots --version")
  end
end
