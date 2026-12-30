class Dartclaw < Formula
  desc "Security-conscious AI agent runtime"
  homepage "https://github.com/DartClaw/dartclaw"
  version "0.32.1"
  license "MIT"

  # The server stores its data in PostgreSQL 14+; `dartclaw init` provisions this local install. Recommended rather
  # than required so `--without-postgresql@18` skips it for an existing, managed or remote server.
  depends_on "postgresql@18" => :recommended

  # Releases carry no Intel Mac archive, so Homebrew refuses an Intel Mac by name.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-macos-arm64.tar.gz"
    sha256 "47f74b629b4b5aeacd8107bb3e1764018e915524ea63bcba0b8c0d27222d2a7c"
  end

  on_linux do
    on_intel do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-x64.tar.gz"
      sha256 "87e42b094c2fb777782d8d18e76175ebe1591126b8ca4ae3791fa69640355647"
    end

    on_arm do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-arm64.tar.gz"
      sha256 "cd7590c27ccaaa5a8d659794a0dbccd89cb39d0ee055543ed4728b374b5b3a43"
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
