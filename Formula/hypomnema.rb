class Hypomnema < Formula
  desc "Archive GitHub issues and pull request discussions in Git"
  homepage "https://github.com/curedbylethe/hypomnema"
  url "https://github.com/curedbylethe/hypomnema/archive/refs/tags/v0.1.0.tar.gz"
  # Add the SHA-256 of the published source archive before merging.
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on "git"

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", "-buildvcs=false",
           *std_go_args(output: bin/"git-forge", ldflags: "-X main.version=v#{version}"),
           "./cmd/git-forge"
  end

  test do
    assert_match "hypomnema git-forge v#{version} (format v1)", shell_output("#{bin}/git-forge --version")
  end
end
