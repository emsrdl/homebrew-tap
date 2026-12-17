class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.10.0/dots-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "7cdc132e9051418644798b5667f15c01ab7cc1ef15e6499db14da6862d274bd2"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.10.0/dots-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "fdfcccb4d1b63c56c3cec559ac353947408e630857fda5908a8ae8f6c85ffb41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.10.0/dots-v0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b2f8953ca64cf911efb4034221cd34a54f8906b74a0cbce5c3aef71bec160f5b"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.10.0/dots-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b19274594044c6d709cdaa9c417cc85dac3c43e941e76a48503919e3c562eef"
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
