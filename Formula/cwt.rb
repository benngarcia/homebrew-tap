class Cwt < Formula
  desc "A TUI tool to manage Git Worktrees for AI coding agents"
  homepage "https://github.com/bucket-robotics/claude-worktree"
  url "https://rubygems.org/downloads/claude-worktree-0.3.0.gem"
  sha256 "e21c5fd4368c26d56fa081f01db4b811bb0e880d13de53a139f9f4222c337449"
  license "MIT"

  depends_on "ruby"

  def install
    ENV["GEM_HOME"] = libexec
    ENV["GEM_PATH"] = libexec
    system "gem", "install", "--no-document", cached_download
    bin.install libexec/"bin/cwt"
    bin.env_script_all_files(libexec/"bin", GEM_HOME: ENV["GEM_HOME"], GEM_PATH: ENV["GEM_PATH"])
  end

  test do
    system "#{bin}/cwt", "--version"
  end
end
