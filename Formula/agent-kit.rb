class AgentKit < Formula
  desc "Install shared skills and rules for Claude Code, Codex, and OpenCode"
  homepage "https://github.com/curedbylethe/agent-kit"
  url "https://github.com/curedbylethe/agent-kit/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "12c6986a75572a4cb8d84b9b857cc719dbba9bd0fd340460da80cc69f23ac49e"
  license "Apache-2.0"
  head "https://github.com/curedbylethe/agent-kit.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/curedbylethe/homebrew-tap/releases/download/agent-kit-0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "5c24bada496783f093aad3cb646ab9183ae3753f4db81ba41dcbbc641bf5f8fc"
    sha256 cellar: :any,                 x86_64_linux: "1eee600d3087bfddd472ac68c3d672adc8fdf26f5b1a85435ff84b21d30d015d"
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
