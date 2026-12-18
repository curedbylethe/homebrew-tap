class Poros < Formula
  desc "Stage local files from the terminal into a macOS drag shelf"
  homepage "https://github.com/curedbylethe/poros"
  url "https://github.com/curedbylethe/poros.git",
      tag:      "v1.0.2",
      revision: "c207fd5bf6905ef96138673ae062ae2a62e045ca"
  license "MIT"

  bottle do
    root_url "https://github.com/curedbylethe/homebrew-tap/releases/download/poros-1.0.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "2570369d83d7eaa45e4411592405ca418bf9d095b0b1025877f7f391583a0550"
  end

  depends_on macos: :ventura

  def install
    ENV["CODESIGN_IDENTITY"] = "-"
    # Homebrew already sandboxes the build.
    system "./build.sh", "--disable-sandbox"
    libexec.install "build/Poros.app"
    bin.install_symlink libexec/"Poros.app/Contents/MacOS/poros-cli" => "poros"
  end

  def caveats
    <<~EOS
      Other processes running as your user can access or change the shelf.
      Poros quits when Homebrew removes its running executable.
      Quitting clears the shelf.
    EOS
  end

  test do
    assert_equal "poros #{version}", shell_output("#{bin}/poros --version").strip
    system "codesign", "--verify", "--strict", "--deep", libexec/"Poros.app"
  end
end
