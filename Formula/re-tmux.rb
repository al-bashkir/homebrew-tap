class ReTmux < Formula
  desc "Rust port of tmux with a built-in status bar and an AI agent sidebar"
  homepage "https://github.com/al-bashkir/re-tmux"
  license "ISC"

  # No upstream x86_64-apple-darwin asset. The arch dep makes brew refuse
  # macOS Intel before any fetch. The on_intel stub reuses the arm64 URL only
  # so the formula passes the tap-syntax check on every runner. Replace the
  # stub with a real URL and drop the arch dep once upstream builds that target.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.4.0/retmux-v0.4.0-aarch64-macos.tar.gz"
      sha256 "c1a27b63e185dbd3bb5033f93db88fef8ac58345a31ff1ce67410c6ec2c80898"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.4.0/retmux-v0.4.0-aarch64-macos.tar.gz"
      sha256 "c1a27b63e185dbd3bb5033f93db88fef8ac58345a31ff1ce67410c6ec2c80898"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.4.0/retmux-v0.4.0-aarch64-linux.tar.gz"
      sha256 "b2db0653722bc5080353239330cda53b0a94a3bf440324331785afd019d19542"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.4.0/retmux-v0.4.0-x86_64-linux.tar.gz"
      sha256 "c2de8cff36482fc918200b42bf182c112e665576cca94219cbaf4a273b974ecf"
    end
  end

  def install
    bin.install "retmux"
  end

  test do
    # `retmux -V` prints the tmux version it matches (e.g. "tmux 3.8"), not its own.
    assert_match "tmux", shell_output("#{bin}/retmux -V")
  end
end
