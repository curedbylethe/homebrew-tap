class AgentKit < Formula
  desc "Install shared skills and rules for Claude Code, Codex, and OpenCode"
  homepage "https://github.com/curedbylethe/agent-kit"
  url "https://github.com/curedbylethe/agent-kit/archive/refs/tags/v0.4.0.tar.gz"
  version "0.4.0"
  sha256 "f7b58f892623e51967a26a2f83630bf28218eff8aa7acedd62ad303115b86559"
  license "Apache-2.0"
  head "https://github.com/curedbylethe/agent-kit.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/curedbylethe/homebrew-tap/releases/download/agent-kit-0.3.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "13446424c4ffe5712461aff8625a4e179aee3aa4756ac8c1a9e86c2d044a08f7"
    sha256 cellar: :any,                 x86_64_linux: "fa6db948f9615193800ea77869c42d039cb30716b7f74c28b60780e4190e5d9c"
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
