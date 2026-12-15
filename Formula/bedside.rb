class Bedside < Formula
  desc "System monitor with history: a daemon, time-series store, TUI and fleet view"
  homepage "https://theontho.github.io/bedside/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.4.3/bedside-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "6209521f2671984e72f92c1bee17b084cc8b0683c4f5e4b40f086a680ccf75bd"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.4.3/bedside-0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "9d893072521b270c3d5e3c2fa238808c08e953a93947cc932b865babd1241220"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.4.3/bedside-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fcad4d23c52fbcb5ac5cd03b96c7048b422520a7bcc4bf78139fd474cf76d022"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.4.3/bedside-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a01dfbb5986f25a6c44e3c0a3b67c1ad1ef79e19d52018813adff7cdafda118e"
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
