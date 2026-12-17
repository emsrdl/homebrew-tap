class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.2/dots-v0.11.2-aarch64-apple-darwin.tar.gz"
      sha256 "99d254f992b19a460741750767eac51bbe3e5c82422adda87b0e2213c99caf70"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.2/dots-v0.11.2-x86_64-apple-darwin.tar.gz"
      sha256 "cb7d0e7f5928aa6e6548fce2b73fd60896dfc362647b7013b438ec09f68408f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.2/dots-v0.11.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9da3edfd4aa4ed91dfcf6eea41e9b9d6c62659e73ff25b14bf505291b5f8ea3c"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.2/dots-v0.11.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "147838039ba576d675b3bfb1c3db01089a737a7897757d7c24d043cf442ba9d5"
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
