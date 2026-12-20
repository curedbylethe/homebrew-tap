class Hypomnema < Formula
  desc "Archive GitHub issues and pull request discussions in Git"
  homepage "https://github.com/curedbylethe/hypomnema"
  url "https://github.com/curedbylethe/hypomnema/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3f27b0b151385630e8c865239676224ad69ee1350ec17f575d82b6e41da030cb"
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
  end
end
