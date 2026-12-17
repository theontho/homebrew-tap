class AgentCoord < Formula
  desc "Share CPU, RAM, disk and locks between AI coding agents"
  homepage "https://github.com/theontho/agent-coord"
  url "https://github.com/theontho/agent-coord/archive/refs/tags/tools/agent-coord/v0.1.0.tar.gz"
  sha256 "bf52823a6970d12eb2e2191341c807a89110f0d7e34625cc094d8539683b994e"
  license "MIT"
  head "https://github.com/theontho/agent-coord.git", branch: "main"

  livecheck do
    url :stable
    regex(%r{^tools/agent-coord/v(\d+(?:\.\d+)+)$}i)
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download", "-C", "tools/agent-coord"
  end

  def install
    ldflags = if build.head?
      "-X main.buildDev=true"
    else
      "-X main.buildTag=v#{version}"
    end
    cd "tools/agent-coord" do
      system "go", "build", *std_go_args(ldflags:)
    end
  end

  service do
    run [opt_bin/"agent-coord", "serve"]
    keep_alive true
    process_type :interactive
    if OS.mac?
      log_path "#{Dir.home}/Library/Logs/agent-coord.log"
      error_log_path "#{Dir.home}/Library/Logs/agent-coord.log"
    end
  end

  def caveats
    <<~EOS
      This installs the agent-coord command. Start the per-user service with:
        brew services start agent-coord
      Skip that if skill-dump already runs the agent-coord service.
    EOS
  end
  test do
    assert_match "agent-coord v#{version}", shell_output("#{bin}/agent-coord version") unless build.head?
    assert_match "agent-coord", shell_output("#{bin}/agent-coord version")
  end
end
