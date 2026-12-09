class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.1.2/dots-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "92ab1761a39ad03342fc2716eb8c296b7980b7c067e261d05a319071bc856a07"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.1.2/dots-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "37da66c104177929d1b69f7272c60403451d4db76e8810900f99a2d33dd2f50f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.1.2/dots-v0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fc0499630e2ea338dbbdf80c6b5b5d66bd1992106b1d42ccf104bca737d6a8c"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.1.2/dots-v0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "06c8d3ae2b8591e8460dd8dd102e2f2d44ee92cca81ae176f4335bc83385f44b"
    end
  end

  def install
    bin.install "dots"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dots --version")
  end
end
