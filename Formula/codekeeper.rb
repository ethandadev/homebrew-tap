class Codekeeper < Formula
  desc "Track projects, tasks, time, and GitHub issues"
  homepage "https://github.com/ethandadev/homebrew-tap/releases/tag/codekeeper-v0.3.2"
  url "https://github.com/ethandadev/homebrew-tap/releases/download/codekeeper-v0.3.2/codekeeper-0.3.2.tar.gz"
  sha256 "a4fc258e2b2721e8d2ac1a62cdc63ec3f7e3299bd5b233ae7547a2bb6c6c3f76"

  depends_on "gh"
  depends_on "python-tk@3.14"
  depends_on "python@3.14"

  def install
    system "python3.14", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-index",
           "--find-links", buildpath/"wheels", "codekeeper==#{version}"
    bin.install_symlink libexec/"bin/ck", libexec/"bin/codekeeper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ck --version")
    assert_match "ck project add demo", shell_output("#{bin}/ck tutorial")
    assert_match "Open the desktop window.", shell_output("#{bin}/ck gui --help")
    system libexec/"bin/python", "-c", "import tkinter; from codekeeper.window import CodeKeeperWindow"
    assert_match "Sign in to GitHub in your browser.", shell_output("#{bin}/ck github login --help")
  end
end
