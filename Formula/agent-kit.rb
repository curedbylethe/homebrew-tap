class AgentKit < Formula
  desc "Install shared skills and rules for Claude Code, Codex, and OpenCode"
  homepage "https://github.com/curedbylethe/agent-kit"
  url "https://github.com/curedbylethe/agent-kit/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "fd223113c139f94684377c7b9064ff0a25f69a9cf49ab45a886d8b9cae70c793"
  license "Apache-2.0"
  head "https://github.com/curedbylethe/agent-kit.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/curedbylethe/homebrew-tap/releases/download/agent-kit-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "245ac123b676f32ce58e4e6ed6728109c37f9073fa69be070794d5aaea71d6e3"
    sha256 cellar: :any,                 x86_64_linux: "7cbd79e7095646968dc934fa66e564fdd2bfa46d37cd167408e9cdc7067ea3cf"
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
