class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.5.0/dots-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e6ff6737556d3829d14970b3761a428a7d6618eef8916bcbf207fd255199ad4"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.5.0/dots-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "09feb4039e629cf80df917f3ffd8c45b3a997a21703856e8f0130166cddac4a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.5.0/dots-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bc701c74bd3f766e6983df95e83b71bd6f362aa03078aa0f42d720b7b78eb87c"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.5.0/dots-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d6729bcd7584b353f744fe4a6e416523108b9cf9555c6aab1f099c8627460317"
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
