class Koryphos < Formula
  desc "Supervise local coding agents in cmux terminals"
  homepage "https://github.com/curedbylethe/koryphos"
  url "https://github.com/curedbylethe/koryphos/archive/refs/tags/v0.1.0.tar.gz"
  version "0.1.0"
  sha256 "edce5f858ae6b4a3595a1e6c0997b6f4b7602db4d2d14443ce5ba33a2ba94195"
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
