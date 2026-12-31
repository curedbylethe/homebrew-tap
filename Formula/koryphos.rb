class Koryphos < Formula
  desc "Supervise local coding agents in cmux terminals"
  homepage "https://github.com/curedbylethe/koryphos"
  url "https://github.com/curedbylethe/koryphos/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "237c5d25c56a228c8c15084bbbba8da117d308a3deef9c280e377a09df94acc1"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on :macos

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/koryphos"
  end

  test do
    assert_equal %Q({"version":"#{version}"}), shell_output("#{bin}/koryphos version").strip
    system bin/"koryphos", "skill", "install", testpath/"skill"
    assert_path_exists testpath/"skill/SKILL.md"
  end
end
