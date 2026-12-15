class Bedside < Formula
  desc "System monitor with history: a daemon, time-series store, TUI and fleet view"
  homepage "https://theontho.github.io/bedside/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.4.2/bedside-0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "e21e0f1c3e96569fb3288087211d290b39c9a1ebff64de7d318e7b929b812fc2"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.4.2/bedside-0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "c22b06a81fad85a29f4478b8d2484484ce1abe7abf57150b3f5ca154d775d942"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.4.2/bedside-0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff21406106bdf5374ffb5525f96ac8a5d6a0186053276136f6853ee7a13ee431"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.4.2/bedside-0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51fc72eeb5380ecc9040b66db356e4c11315910b1c15a3fdc787148c2282a1e0"
    end
  end

  def install
    bin.install "bedside"
    # releases made before the helper existed ship none
    bin.install "bedside-rapl" if OS.linux? && File.exist?("bedside-rapl")
    doc.install "README.md", "INSTALL.md"
  end

  service do
    run [opt_bin/"bedside", "daemon"]
    keep_alive true
    process_type :background
  end

  test do
    assert_match "bedside #{version}", shell_output("#{bin}/bedside --version")
  end
end
