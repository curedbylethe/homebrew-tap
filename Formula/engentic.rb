class Engentic < Formula
  desc "Install shared skills and rules for Claude Code, Codex, and OpenCode"
  homepage "https://github.com/curedbylethe/Engentic"
  url "https://github.com/curedbylethe/Engentic/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "6761cfd5770689d1043e8b17226ef1a114a96ceed374b1a0b5a9417daa691e54"
  license "Apache-2.0"
  head "https://github.com/curedbylethe/Engentic.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/curedbylethe/homebrew-tap/releases/download/engentic-0.7.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0cf37d31b0988a441bdcd044bcd5581e08cef15e956171deb47881b621c66362"
    sha256 cellar: :any,                 x86_64_linux: "1970b62f5b44299db465ad3bb66adc0d6aee127af82ddf30381df6e6c8025fb3"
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
