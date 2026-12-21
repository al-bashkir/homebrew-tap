class Duckpond < Formula
  desc "Encrypted environment-variable profiles with GPG or age passphrase"
  homepage "https://github.com/al-bashkir/duckpond"
  license "MIT"

  # No upstream x86_64-apple-darwin asset. The arch dep makes brew refuse
  # macOS Intel before any fetch. The on_intel stub reuses the arm64 URL only
  # so the formula passes the tap-syntax check on every runner. Replace the
  # stub with a real URL and drop the arch dep once upstream builds that target.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/al-bashkir/duckpond/releases/download/v0.2.3/duckpond-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "bf090b5d7a38b1d04c96463bf57ba4993feb376fbf7c9e83ad08fdcfef129cf3"
    end
    on_intel do
      url "https://github.com/al-bashkir/duckpond/releases/download/v0.2.3/duckpond-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "bf090b5d7a38b1d04c96463bf57ba4993feb376fbf7c9e83ad08fdcfef129cf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-bashkir/duckpond/releases/download/v0.2.3/duckpond-v0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9f75a80c25e5b7ddb11c8d8d3615a51c31ce00121577194bee83c1e455bc795a"
    end
    on_intel do
      url "https://github.com/al-bashkir/duckpond/releases/download/v0.2.3/duckpond-v0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1b406954d0ff59c891f8225256e754d6f3ea6794bdca54423f5c9c6c3ac35fae"
    end
  end

  def install
    bin.install "duckpond"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/duckpond --version")
  end
end
