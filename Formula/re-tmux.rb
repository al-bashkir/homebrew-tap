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
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.0/retmux-v0.5.0-aarch64-macos.tar.gz"
      sha256 "6cb843ba58f09d816c9f930c8e09f5a335b9a9f38d44a5a1e0e8784f1a519b6f"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.0/retmux-v0.5.0-aarch64-macos.tar.gz"
      sha256 "6cb843ba58f09d816c9f930c8e09f5a335b9a9f38d44a5a1e0e8784f1a519b6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.0/retmux-v0.5.0-aarch64-linux.tar.gz"
      sha256 "303f2153bfc7b2f2a03835d8af925ac9a9605a70b528cadb6ad90c6d001bc661"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.0/retmux-v0.5.0-x86_64-linux.tar.gz"
      sha256 "e0ea2bb9d331bd16fe6899f22aa2bd33bf291f939e5f2ac3fb125417636d0f17"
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
