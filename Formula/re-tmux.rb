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
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.3.0/retmux-v0.3.0-aarch64-macos.tar.gz"
      sha256 "9273c2f6fa74fbc500f31192cc5dfd1d04779bbd41d0492c89c7ba469773e291"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.3.0/retmux-v0.3.0-aarch64-macos.tar.gz"
      sha256 "9273c2f6fa74fbc500f31192cc5dfd1d04779bbd41d0492c89c7ba469773e291"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.3.0/retmux-v0.3.0-aarch64-linux.tar.gz"
      sha256 "f4674d21ed73080edbf21002115c6fbf92c7a184d86265613bb598c0f1d510bf"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.3.0/retmux-v0.3.0-x86_64-linux.tar.gz"
      sha256 "322849a5d01a25aa28ec6a2dd5acf86f213525dd9ff82b462cd2542954ce05ab"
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
