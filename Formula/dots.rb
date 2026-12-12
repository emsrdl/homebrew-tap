class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.7.0/dots-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "ca8d9b3c56a8f28d96bbda5c65363f1acc75248a6b60cee14c5007731b0a0234"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.7.0/dots-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "f0a9857098bb9b05443c21563dbe1e604826ffbf710b0caeb3a861a0e06979f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.7.0/dots-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "786cdb95b9fb690343f3d0ba4469c99f4659da0ac2482cd1f432f2aaab87b296"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.7.0/dots-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "61adb741cdde2a9b501351641ce44bc62f62e8b4d14e42f66c783eccc6bde0f9"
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
