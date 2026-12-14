class Dartclaw < Formula
  desc "Security-conscious AI agent runtime"
  homepage "https://github.com/DartClaw/dartclaw"
  version "0.30.0"
  license "MIT"

  # The server stores its data in PostgreSQL 14+; `dartclaw init` provisions this local install. Recommended rather
  # than required so `--without-postgresql@18` skips it for an existing, managed or remote server.
  depends_on "postgresql@18" => :recommended

  # Releases carry no Intel Mac archive, so Homebrew refuses an Intel Mac by name.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-macos-arm64.tar.gz"
    sha256 "65e7ce420f52e74ccf9bbe6e460871fc12aa652deb85bfe6b3d6c46a91badf6a"
  end

  on_linux do
    on_intel do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-x64.tar.gz"
      sha256 "d9abf5fcf51081eee0f6061764a69b2954cfd0378b16c74aea507c2353d144ef"
    end

    on_arm do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-arm64.tar.gz"
      sha256 "4117e42e8ce1f7079fbc5d4b9dfb3c0dc1aeb19ade089ac2290e34f22d73e7be"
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
