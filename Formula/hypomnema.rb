class Hypomnema < Formula
  desc "Archive GitHub issues and pull request discussions in Git"
  homepage "https://github.com/curedbylethe/hypomnema"
  url "https://github.com/curedbylethe/hypomnema/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3260c1d21b3ec91c2f82bf8a0d0e274d88a032124caabfc2606b7310352aae7d"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", "-buildvcs=false",
           *std_go_args(output: bin/"git-forge", ldflags: "-X main.version=v#{version}"),
           "./cmd/git-forge"
  end

  test do
    assert_match "hypomnema git-forge v#{version} (format v1)", shell_output("#{bin}/git-forge --version")
    system "git", "init", "--quiet"
    assert_match "uninitialized", shell_output("#{bin}/git-forge status")
  end
end
