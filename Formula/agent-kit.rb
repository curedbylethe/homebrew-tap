class AgentKit < Formula
  desc "Install shared skills and rules for Claude Code, Codex, and OpenCode"
  homepage "https://github.com/curedbylethe/agent-kit"
  url "https://github.com/curedbylethe/agent-kit/archive/51e050b25d56f3b7435fe3b3e3978fd6a946042a.tar.gz"
  version "0.3.1"
  sha256 "f80e7ac687ebad469b1489e38a654de74ddd87698cf188d410321769eba56b36"
  license "Apache-2.0"
  head "https://github.com/curedbylethe/agent-kit.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  # Bottles are published by brew pr-pull after tap CI builds them.
  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/agent-kit"
  end

  def caveats
    <<~EOS
      Run `agent-kit install --apply` to install the managed rules and skills,
      then run `agent-kit doctor` to check the installation.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-kit --version")
    assert_match "\"mode\": \"dry-run\"",
                 shell_output("#{bin}/agent-kit install --dry-run --home #{testpath}/home")
  end
end
