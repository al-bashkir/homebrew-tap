class Sshelf < Formula
  desc "TUI for managing SSH connections"
  homepage "https://github.com/al-bashkir/sshelf"
  license "MIT"
  # Renamed from ssh-tui (last 1.3.4); version restarted at 0.1.0, so bump the scheme to upgrade migrated installs.
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/al-bashkir/sshelf/releases/download/v0.7.0/sshelf_v0.7.0_darwin_arm64.tar.gz"
      sha256 "72e5b66c634c7513ae42401b4718e92d7e0e299b678fcbac99f2ae9fb7690938"
    end
    on_intel do
      url "https://github.com/al-bashkir/sshelf/releases/download/v0.7.0/sshelf_v0.7.0_darwin_amd64.tar.gz"
      sha256 "15cb4a75b4b5cf336acda6d846db4eccfe19d17da49545855af221aa9998dda3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-bashkir/sshelf/releases/download/v0.7.0/sshelf_v0.7.0_linux_arm64.tar.gz"
      sha256 "447d056683480f38a055fed6ff659bfbd4d1647ae4dc0198d7d2b1aecb34af5b"
    end
    on_intel do
      url "https://github.com/al-bashkir/sshelf/releases/download/v0.7.0/sshelf_v0.7.0_linux_amd64.tar.gz"
      sha256 "3beffca3b8cc6aab622e88b3b99e351f4efac7fb8af46cf87c801e36bab23668"
    end
  end

  def install
    bin.install "sshelf"
    generate_completions_from_executable(bin/"sshelf", "completion", shells: [:bash, :zsh])
  end

  test do
    assert_path_exists bin/"sshelf"
    assert_predicate bin/"sshelf", :executable?
  end
end
