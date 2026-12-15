class Poros < Formula
  desc "Stage local files from the terminal into a macOS drag shelf"
  homepage "https://github.com/curedbylethe/poros"
  url "https://github.com/curedbylethe/poros.git",
      tag:      "v1.0.1",
      revision: "b5e952de16143dde14b78ccee8fac17775fc8cc3"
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
