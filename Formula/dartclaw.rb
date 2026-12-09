class Dartclaw < Formula
  desc "Security-conscious AI agent runtime"
  homepage "https://github.com/DartClaw/dartclaw"
  version "0.29.0"
  license "MIT"

  # The server stores its data in PostgreSQL 14+; `dartclaw init` provisions this local install. Recommended rather
  # than required so `--without-postgresql@18` skips it for an existing, managed or remote server.
  depends_on "postgresql@18" => :recommended

  # Releases carry no Intel Mac archive, so Homebrew refuses an Intel Mac by name.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-macos-arm64.tar.gz"
    sha256 "621ac058f4aebe1e61d289fbb89213d3b63772915951c3ad17e4b15cf982c180"
  end

  on_linux do
    on_intel do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-x64.tar.gz"
      sha256 "fe85fa1c29715149fdc4121ce7fab6d617f029e63b7f8a673863454cb635919d"
    end

    on_arm do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-arm64.tar.gz"
      sha256 "17a68bbc66450ebf61dca23bad10426f3e6caccdcefabe28a8455cd8502d4f56"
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
