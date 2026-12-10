class Bedside < Formula
  desc "System monitor with history: a daemon, time-series store, TUI and fleet view"
  homepage "https://theontho.github.io/bedside/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.2.0/bedside-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "8ffabfdc5072daf95c55d6aa0a785d65d2e4b249deeddfc2d78b50dafb7bd09b"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.2.0/bedside-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "abc744bd4b407d3b2d927d95a78f06aeef190f8ba5388f040a989f4ab74f7457"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.2.0/bedside-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a43de3c538b1df100306292bca62b92cef27b9a30dcdb61680b40b9709df74f7"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.2.0/bedside-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1cd92af42fc398fea817dc8097652a4de04e67a84552cf107d5e8fddf3964686"
    end
  end

  def install
    bin.install "bedside"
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
