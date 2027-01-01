class Dartclaw < Formula
  desc "Security-conscious AI agent runtime"
  homepage "https://github.com/DartClaw/dartclaw"
  version "0.33.0"
  license "MIT"

  # The server stores its data in PostgreSQL 14+; `dartclaw init` provisions this local install. Recommended rather
  # than required so `--without-postgresql@18` skips it for an existing, managed or remote server.
  depends_on "postgresql@18" => :recommended

  # Releases carry no Intel Mac archive, so Homebrew refuses an Intel Mac by name.
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-macos-arm64.tar.gz"
    sha256 "8010e6a235a897ab4df27883c7b12b259ac404fd926ef9dbfdcf46df356a13c7"
  end

  on_linux do
    on_intel do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-x64.tar.gz"
      sha256 "feca7842aab0559dc4d25c06fbcf9dd6a00ef090eaf341fab6376d37dcc737df"
    end

    on_arm do
      url "https://github.com/DartClaw/dartclaw/releases/download/v#{version}/dartclaw-v#{version}-linux-arm64.tar.gz"
      sha256 "d3ea446eaea3c20151bccc054f6024171528fbb33696ecfd71fb776afb5a343b"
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
