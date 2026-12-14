class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.8.0/dots-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "093a13e5f94c8fcd4360ea2188e10a5834b3fe48666ed83afbb1060a95b6dcc1"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.8.0/dots-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "ddb6c924cb9c553ee6a1c19e291345dfc671070a618498423cbf9b622203f3d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.8.0/dots-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "46d54e5d18f7d7828c5eb1dbe74fb6313e525fd19c1cc32ef257c84fa92b362e"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.8.0/dots-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d3c306c9c0812a8f467809c3bab364f8cf3a3b9c3013c202b5566220fb4ac40"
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
