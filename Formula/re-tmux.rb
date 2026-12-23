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
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.1/retmux-v0.5.1-aarch64-macos.tar.gz"
      sha256 "31d318f217204dd6fdac5de17223ee54c66f84925d2db717e90ccf5b290d3163"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.1/retmux-v0.5.1-aarch64-macos.tar.gz"
      sha256 "31d318f217204dd6fdac5de17223ee54c66f84925d2db717e90ccf5b290d3163"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.1/retmux-v0.5.1-aarch64-linux.tar.gz"
      sha256 "078b8b9c68c72a35d2517bbaffa9ea50129ce9efb5dfa08239641f23c028c06b"
    end
    on_intel do
      url "https://github.com/al-bashkir/re-tmux/releases/download/v0.5.1/retmux-v0.5.1-x86_64-linux.tar.gz"
      sha256 "b1d80cdd521c228454d51dee7ea3cebe794452bf39782501a24bd41dcfeb8043"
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
