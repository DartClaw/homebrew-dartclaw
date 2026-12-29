class Dartclaw < Formula
  desc "Security-conscious AI agent runtime"
  homepage "https://github.com/DartClaw/dartclaw"
  version "0.32.0"
  license "MIT"

  # The server stores its data in PostgreSQL 14+; `dartclaw init` provisions this local install. Recommended rather
  # than required so `--without-postgresql@18` skips it for an existing, managed or remote server.
  depends_on "postgresql@18" => :recommended

  # Releases carry no Intel Mac archive, so Homebrew refuses an Intel Mac by name.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-macos-arm64.tar.gz"
    sha256 "e8edbbc26e985e062c8e5e91f07f4762a73a559ac000f03f2dbd989be4d39698"
  end

  on_linux do
    on_intel do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-x64.tar.gz"
      sha256 "cfd1fddec63b56fb831a204c325bb9b399b3b5e4a9790a219326fb60bbc5ad19"
    end

    on_arm do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-arm64.tar.gz"
      sha256 "47f7b7bf1626ae7bc7c82f9dea9d3a340d5fd13e151d90635ab146aad318eb1f"
    end
  end

  def install
    bin.install "bin/dartclaw"
    lib.install Dir["lib/*"]
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/dartclaw --version").strip
  end
end
