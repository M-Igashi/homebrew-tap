class Mp3rgain < Formula
  desc "Lossless MP3/M4A volume adjustment - a modern mp3gain replacement written in Rust"
  homepage "https://mp3rgain.tyna.ninja/"
  url "https://github.com/M-Igashi/mp3rgain/releases/download/v3.19.0/mp3rgain-v3.19.0-macos-universal.tar.gz"
  sha256 "f9be10d8806112d25148aa56e8d1daac8e5d5c4a277e3665e7b474ebc7bcb155"
  version "3.19.0"
  license "MIT"

  def install
    bin.install "mp3rgain"
  end

  test do
    assert_match "mp3rgain", shell_output("#{bin}/mp3rgain -v")
  end
end
