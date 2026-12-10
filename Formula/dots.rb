class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.3.0/dots-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "33c66054c463fb15a0a54b1dc129012307ff429500939114407887651d9656e9"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.3.0/dots-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "8f0ee3d11b08f5921d6d187decf8fc82a7b510570b7317d629894a253ec6abec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.3.0/dots-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ed0ebd244b3a4cd51cfa3ea414528bf879244d9ca5e7ce0254539cd7288002c"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.3.0/dots-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c98c0b35d0ae32d7ef3d50d2b64d9b4d18dec99a570058f438a7a6ca56946ac2"
    end
  end

  def install
    bin.install "dots"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dots --version")
  end
end
