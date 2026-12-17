class PrCoord < Formula
  desc "Multi-host pull request landing coordinator"
  homepage "https://github.com/theontho/agent-coord"
  url "https://github.com/theontho/agent-coord/archive/refs/tags/tools/pr-coordinator/v0.1.0.tar.gz"
  sha256 "be260285fdc1f8d9050c0824532fbfbe4df595b159ced77fed03078bfa7fa0d7"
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
      "-X github.com/theontho/agent-coord/tools/pr-coordinator.buildDev=true"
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
