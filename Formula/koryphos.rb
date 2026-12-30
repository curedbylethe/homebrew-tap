class Koryphos < Formula
  desc "Supervise local coding agents in cmux terminals"
  homepage "https://github.com/curedbylethe/koryphos"
  url "https://github.com/curedbylethe/koryphos/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "ffb9fc0f0582051315b28fe0fb285512c1e5891cf6e3305ccdee6922d4f29626"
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
