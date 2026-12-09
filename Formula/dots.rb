class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.1.1/dots-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "7447c79602dc862871c1a13f6177e4d28fe32bd50328f8a0934aa718c1cd8dea"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.1.1/dots-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "074a99057841a0d94d69e2458b1e11043e3eba50330238a4634c6e70bd87c3d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.1.1/dots-v0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9eab05e5718953007bf8d127e5d8da239cd2fe3372cac22eb0aff80e4a8e7f49"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.1.1/dots-v0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3034f3ceea7468b08f6316fd01e3ff40d6c00467a37140bb45ea6ece4fe70868"
    end
  end

  def install
    bin.install "dots"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dots --version")
  end
end
