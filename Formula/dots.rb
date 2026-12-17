class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.0/dots-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e1fce7e2bab8c4c8e3c6cd47b9cf4a5a92abfb520a93aea203d2cae3287c319"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.0/dots-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ab124292d8390111a74a557747f7e1bfbe5669310dedd146ba597def8dacab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.0/dots-v0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "040a361f7e7d0bcaf1f9009ccccd66a76ba5238c59fda6bcbc80be3f1274c9cd"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.11.0/dots-v0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "16d66fbf22d550cde9d89f5946162510bc92d6b50beb58c95b2d76be3b66c28e"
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
