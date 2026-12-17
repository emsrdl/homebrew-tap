class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.1/dots-v0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "8bedb9d8ccdcbd9af74a12883bc4e495d6d9de9d843727a2e386ffa6aa14dc88"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.1/dots-v0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "9823f4b5c8eb71c32ff24a02357faddd97456ee2ebdfef2094d363b2a64fabb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.1/dots-v0.11.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "689f58ac0cb8f5af823b0dc1a3790cd98b9f5e931cb26f6b275f879eb474226e"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.1/dots-v0.11.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "18d53f4df6b1ae8556e6dcbd440a7ce2049ce1c03e2787b87de9b85d91cf0211"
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
