class Bedside < Formula
  desc "System monitor with history: a daemon, time-series store, TUI and fleet view"
  homepage "https://theontho.github.io/bedside/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.3.0/bedside-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "957fdfa1938a45568c65f847ba82d5df757347a7824394de337a8947c6b692a5"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.3.0/bedside-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "9c8aa0325d16c5cfe5d061d822ca42bc52709243a2dbd0922e16a021b40c65e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.3.0/bedside-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd2d9cbb97d7c2f3ecaefaa15bd11a8e20bc10b3282388efbf471174f7187f6e"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.3.0/bedside-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4283ec01d8a1a43310c0e3a4f593edd417868e33bc86ff34f87cbbbd6195170"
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
