class Hypomnema < Formula
  desc "Archive GitHub issues and pull request discussions in Git"
  homepage "https://github.com/curedbylethe/hypomnema"
  url "https://github.com/curedbylethe/hypomnema/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3260c1d21b3ec91c2f82bf8a0d0e274d88a032124caabfc2606b7310352aae7d"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/curedbylethe/homebrew-tap/releases/download/hypomnema-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "348e1f522a7c525b7da13985322d1836bdbaa0704368a9fbbe9775d6ebdae0fd"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "25866c4286d766ebc6b2590bab385970da7724fade7fd65940e8f960eccfc329"
  end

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
