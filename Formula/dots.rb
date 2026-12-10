class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.5.1/dots-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "c32233ef897a407c8f21d4d22ab647558ea2ede0a66cb4f9613a7de18be0a40b"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.5.1/dots-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "08af7c2b2b437e34c12d303321203e73aa0b63906ff0f0eeb40c32943f2e5d9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.5.1/dots-v0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bfe2251259aa912ec3fb87cb4b19516705a2a664aba804c5130321a0658f889a"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.5.1/dots-v0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8242f736c7e235f54c5d4ebfb55e7f5d51676da37520f89292ae2ca568126c3e"
    end
  end

  def install
    bin.install "dots"
    generate_completions_from_executable(bin/"dots", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dots --version")
    assert_match "complete -c dots", shell_output("#{bin}/dots completions fish")
  end
end
