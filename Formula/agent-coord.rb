class AgentCoord < Formula
  desc "Share CPU, RAM, disk and locks between AI coding agents"
  homepage "https://github.com/theontho/agent-coord"
  url "https://github.com/theontho/agent-coord/archive/refs/tags/tools/agent-coord/v0.1.1.tar.gz"
  sha256 "cd7301f8424c999cf0e03e3d4fa54b8b34c023b9d3ab567fbf3cb917ef1002fb"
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
    if OS.linux?
      (lib/"systemd/user").install "tools/agent-coord/agents.slice",
                                   "tools/agent-coord/leases.slice"
    end
  end

  service do
    run [opt_bin/"agent-coord", "serve"]
    keep_alive true
    # Match skill-dump's unit name so `journalctl --user -u agent-coord` works.
    # Leave the macOS label as Homebrew's default: skill-dump owns
    # com.theontho.agent-coord, and reusing it would overwrite that plist.
    name linux: "agent-coord"
    if OS.mac?
      process_type :interactive
      log_path "#{Dir.home}/Library/Logs/agent-coord.log"
      error_log_path "#{Dir.home}/Library/Logs/agent-coord.log"
    end
    restart_delay 2 if OS.linux?
  end

  def caveats
    if OS.linux?
      <<~EOS
        This installs the agent-coord command and the agents.slice and
        leases.slice units. The RAM ceilings are in those files. Link them
        once, unless skill-dump already installed them:

          systemctl --user link #{opt_lib}/systemd/user/agents.slice
          systemctl --user link #{opt_lib}/systemd/user/leases.slice
          systemctl --user daemon-reload

        An already-running slice keeps its current limits until the user
        manager restarts. Start the per-user service with:
          brew services start agent-coord
        Logs: journalctl --user -u agent-coord

        Skip the service if skill-dump already runs agent-coord.service.
        Both would listen on the same socket.
      EOS
    else
      <<~EOS
        This installs the agent-coord command. Start the per-user service with:
          brew services start agent-coord
        Skip that if skill-dump already runs the agent-coord service.
      EOS
    end
  end
  test do
    assert_match "agent-coord v#{version}", shell_output("#{bin}/agent-coord version") unless build.head?
    assert_match "agent-coord", shell_output("#{bin}/agent-coord version")
  end
end
