class Bedside < Formula
  desc "System monitor with history: a daemon, time-series store, TUI and fleet view"
  homepage "https://theontho.github.io/bedside/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.5.0/bedside-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "a662b21383777be4f96da7300ef3583544b23956aed0efed90ad431292d726a2"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.5.0/bedside-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "cd4b527e283ba2e1c62d3453bd032b1aaefd627b4409879e355a82309c0c5d6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/theontho/bedside/releases/download/v0.5.0/bedside-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f92973a66877a8518c016ff63be9111e8271a69989fafafd0c55c065ae40e01"
    end
    on_intel do
      url "https://github.com/theontho/bedside/releases/download/v0.5.0/bedside-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c808443c86008e66306b4737cd18bebd00e1d70574f949e03b258d4c46f62254"
    end
  end

  def install
    bin.install "bedside"
    # releases made before the helpers existed ship none
    bin.install "bedside-read" if OS.linux? && File.exist?("bedside-read")
    bin.install "bedside-smart" if OS.linux? && File.exist?("bedside-smart")
    bin.install "bedside-vcio" if OS.linux? && File.exist?("bedside-vcio")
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
