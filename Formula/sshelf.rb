class Sshelf < Formula
  desc "TUI for managing SSH connections"
  homepage "https://github.com/al-bashkir/sshelf"
  license "MIT"
  # Renamed from ssh-tui (last 1.3.4); version restarted at 0.1.0, so bump the scheme to upgrade migrated installs.
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/al-bashkir/sshelf/releases/download/v0.6.0/sshelf_v0.6.0_darwin_arm64.tar.gz"
      sha256 "3538bc054ab36da7dab560e2bfbc4f840c108e9c38633d8bc607c7ec7f0f9618"
    end
    on_intel do
      url "https://github.com/al-bashkir/sshelf/releases/download/v0.6.0/sshelf_v0.6.0_darwin_amd64.tar.gz"
      sha256 "97435882fe987cde4044224d930109976fd927d256dafb6c822645b71f2583bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/al-bashkir/sshelf/releases/download/v0.6.0/sshelf_v0.6.0_linux_arm64.tar.gz"
      sha256 "2b0da4f68c0bfe6760dae604cd641e7c5f4d5abd6b1fd45191a56bb98092d618"
    end
    on_intel do
      url "https://github.com/al-bashkir/sshelf/releases/download/v0.6.0/sshelf_v0.6.0_linux_amd64.tar.gz"
      sha256 "f0d84ad778c3d817bc73742f82f68a7de7363175f23668e5a27fec020b9f9303"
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
