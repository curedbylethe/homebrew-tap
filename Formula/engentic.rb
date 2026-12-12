class Engentic < Formula
  desc "Install shared skills and rules for Claude Code, Codex, and OpenCode"
  homepage "https://github.com/curedbylethe/Engentic"
  url "https://github.com/curedbylethe/Engentic/archive/refs/tags/v0.5.2.tar.gz"
  sha256 "ccfd5b9d3cb6a8edb2df5ea889e383d09bfd4d0e052d4160269f717388bdf14d"
  license "Apache-2.0"
  head "https://github.com/curedbylethe/Engentic.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/curedbylethe/homebrew-tap/releases/download/engentic-0.5.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "2368059d18be49a71eaf0d9ec83c4a9fd8ef991ee3a6f4c194acc2724d6c43e0"
    sha256 cellar: :any,                 x86_64_linux: "4cc6c9d3915a3cddbe1f389fa0d6a50a4ab727d9936140dc8355bb041642262c"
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
