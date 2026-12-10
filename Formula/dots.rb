class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.4.0/dots-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "a502f31bb70ef897b640a9b3f811035868a9e65001bad00dae3966ae07f6ccff"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.4.0/dots-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "d343b77e0e45ae6fafecb209783fbd5ff4d08e6c2ba2c0976bda3f840829cb14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.4.0/dots-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "43083f6fa934ecd330adc9a4ad6077f23867ec9b84363b52f2fb5da8fc047b27"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.4.0/dots-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "77e50c8c9ed4db948988260c4ecd8252498707ce0a577df5293f20ac63929e02"
    end
  end

  def install
    bin.install "dots"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dots --version")
  end
end
