class AppleFeedbackCli < Formula
  desc "Native macOS CLI for filing Apple Feedback Assistant drafts with privatized diagnostics"
  homepage "https://github.com/theontho/apple-feedback-cli"
  url "https://github.com/theontho/apple-feedback-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "591e896658fb4c4e9f6f7f8336d306cd75661276ed83494de72aae846a5bbc72"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "apple-feedback", "apple_feedback"
    bin.install_symlink libexec/"apple-feedback"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match "apple-feedback #{version}", shell_output("#{bin}/apple-feedback --version")
    assert_match "public.macos", shell_output("#{bin}/apple-feedback forms")
  end
end
