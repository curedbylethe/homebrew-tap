class Engentic < Formula
  desc "Install shared skills and rules for Claude Code, Codex, and OpenCode"
  homepage "https://github.com/curedbylethe/Engentic"
  url "https://github.com/curedbylethe/Engentic/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "999cc5b8355ff5bc93ee1cba32640d7c79a172019f68e4406f42a5ea7f5f7690"
  license "Apache-2.0"
  head "https://github.com/curedbylethe/Engentic.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  # Bottles are published by brew pr-pull after tap CI builds them.
  # The v0.4.2 source predates the rename and still has cmd/agent-kit;
  # later releases build from cmd/engentic. Both produce bin/engentic.
  def install
    cmd_path = File.exist?("cmd/engentic") ? "./cmd/engentic" : "./cmd/agent-kit"
    system "go", "build", *std_go_args(output: bin/"engentic", ldflags: "-s -w"), cmd_path
  end

  def caveats
    <<~EOS
      Run `engentic install --apply` to install the managed rules and skills,
      then run `engentic doctor` to check the installation.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/engentic --version")
    assert_match "\"mode\": \"dry-run\"",
                 shell_output("#{bin}/engentic install --dry-run --home #{testpath}/home")
  end
end
