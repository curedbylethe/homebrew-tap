class Koryphos < Formula
  desc "Supervise local coding agents in cmux terminals"
  homepage "https://github.com/curedbylethe/koryphos"
  url "https://github.com/curedbylethe/koryphos/archive/6c5d2c1f6b2dbbb879f30c55abc4d6507de3ac8b.tar.gz"
  version "0.0.0"
  sha256 "974baf84da1c48a36e3274c08ccc93417e880edcbd80e5961ff32e0179c4fb56"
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
