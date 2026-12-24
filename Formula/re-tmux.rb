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
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.2/retmux-v0.5.2-aarch64-macos.tar.gz"
      sha256 "db0b352f535bda50ccf7633d9a555f2694bff8d97fde91202e69c2e6b44700fb"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.2/retmux-v0.5.2-aarch64-macos.tar.gz"
      sha256 "db0b352f535bda50ccf7633d9a555f2694bff8d97fde91202e69c2e6b44700fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.2/retmux-v0.5.2-aarch64-linux.tar.gz"
      sha256 "2fb1a69c3ca47b769b92cfe5c222b355e2510f189732ce235e6e772c9d539838"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.2/retmux-v0.5.2-x86_64-linux.tar.gz"
      sha256 "55454984f1570c58add2b37414acf36a2078a07a610683105a56e36695b4a237"
    end
  end

  def install
    bin.install "retmux"
    bash_completion.install "completions/retmux.bash" => "retmux"
    zsh_completion.install  "completions/_retmux"
  end

  test do
    # `retmux -V` prints the tmux version it matches (e.g. "tmux 3.8"), not its own.
    assert_match "tmux", shell_output("#{bin}/retmux -V")
  end
end
