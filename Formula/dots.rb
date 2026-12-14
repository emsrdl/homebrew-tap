class Dots < Formula
  desc "Dotfiles manager: file-level symlinks, profiles, packages and git sync"
  homepage "https://github.com/emsrdl/dots"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.9.0/dots-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "e1ab135d0179d4063cb5c329e47be33155bb48940b49cf0dcf11f990ecd25afc"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.9.0/dots-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "6b31c23ef7e3d3db46d84f94898f9c7a2908a3e161f6673f4acc43797ccbccd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emsrdl/dots/releases/download/v0.9.0/dots-v0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "406d49c4e2377443aaa110107a32120c77c30d41eb918ef911bda445d99af443"
    end
    on_intel do
      url "https://github.com/emsrdl/dots/releases/download/v0.9.0/dots-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e2a42d51a9a4a609496ef2100c8a66b0485eb42e8197954de4d5ee0b7dfbf863"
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
