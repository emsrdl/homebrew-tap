class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.6.0/dots-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "00b22a6c518e741d35e0139c20f5b15833d8235480dc7fc1b69bb17f8906aa66"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.6.0/dots-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "d05852d810808b52459a83e0f3f6ce4311951621f234735a3ff803221fe8e104"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.6.0/dots-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f030180e8411ead989183f4589d9c5c26bd4f235e8916d4ed40ea7df0b34c92f"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.6.0/dots-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cd31104fc9fc298faa81a6c3d8ec6bc37bce23ecb4d8229d988dc0c64b674d9e"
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
