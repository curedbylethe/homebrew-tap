class Poros < Formula
  desc "Stage local files from the terminal into a macOS drag shelf"
  homepage "https://github.com/curedbylethe/poros"
  url "https://github.com/curedbylethe/poros.git",
      tag:      "v1.0.0",
      revision: "9ad7ca4ac20376f39204646194af0e5846b109a3"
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
      Poros is a local-use prototype. Use disposable files in a trusted account.
      Other processes running as your user can access or change the shelf.
      Native drag receipt with Full Disk Access off is pending manual verification.
      Quit Poros before upgrading or uninstalling. Quitting clears the shelf.
    EOS
  end

  test do
    assert_equal "poros #{version}", shell_output("#{bin}/poros --version").strip
    system "codesign", "--verify", "--strict", "--deep", libexec/"Poros.app"
  end
end
