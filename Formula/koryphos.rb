class Koryphos < Formula
  desc "Supervise local coding agents in cmux terminals"
  homepage "https://github.com/curedbylethe/koryphos"
  url "https://github.com/curedbylethe/koryphos/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "c8808776b75579aae289d8b61369f777de2bfad0de3b3586ef977fed1d28b753"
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
