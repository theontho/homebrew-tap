class PrCoord < Formula
  desc "Multi-host pull request landing coordinator"
  homepage "https://github.com/theontho/agent-coord"
  url "https://github.com/theontho/agent-coord/archive/refs/tags/tools/pr-coordinator/v0.1.1.tar.gz"
  sha256 "dadfc485e2c839976b2ecbbd340b5ec8a71a33f092965526dabf57f964864994"
  license "MIT"
  head "https://github.com/theontho/agent-coord.git", branch: "main"

  livecheck do
    url :stable
    regex(%r{^tools/pr-coordinator/v(\d+(?:\.\d+)+)$}i)
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download", "-C", "tools/pr-coordinator"
  end

  def install
    ldflags = if build.head?
      flags = [
        "-X github.com/theontho/agent-coord/tools/pr-coordinator.buildDev=true",
        "-X github.com/theontho/agent-coord/tools/pr-coordinator.buildTime=#{Time.now.utc.strftime("%Y-%m-%dT%H:%M:%SZ")}",
      ]
      commit = %x(git rev-parse --short=12 HEAD 2>/dev/null).strip
      flags << "-X github.com/theontho/agent-coord/tools/pr-coordinator.buildCommit=#{commit}" if $?.success? && !commit.empty?
      branch = %x(git rev-parse --abbrev-ref HEAD 2>/dev/null).strip
      flags << "-X github.com/theontho/agent-coord/tools/pr-coordinator.buildBranch=#{branch}" if $?.success? && !branch.empty? && branch != "HEAD"
      flags.join(" ")
    else
      "-X github.com/theontho/agent-coord/tools/pr-coordinator.buildTag=v#{version}"
    end
    cd "tools/pr-coordinator/cmd/pr-coord" do
      system "go", "build", *std_go_args(ldflags:)
    end
  end

  test do
    assert_match "pr-coord v#{version}", shell_output("#{bin}/pr-coord version") unless build.head?
    assert_match "pr-coord", shell_output("#{bin}/pr-coord version")
  end
end
