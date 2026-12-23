class Poros < Formula
  desc "Stage local files from the terminal into a macOS drag shelf"
  homepage "https://github.com/curedbylethe/poros"
  url "https://github.com/curedbylethe/poros.git",
      tag:      "v1.1.0",
      revision: "d60ab71f83e2048c2efe138a37cfe1d61017dae1"
  license "MIT"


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
