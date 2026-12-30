class Mp3rgain < Formula
  desc "Lossless MP3/M4A volume adjustment - a modern mp3gain replacement written in Rust"
  homepage "https://mp3rgain.tyna.ninja/"
  url "https://github.com/M-Igashi/mp3rgain/releases/download/v3.20.3/mp3rgain-v3.20.3-macos-universal.tar.gz"
  sha256 "8e70f6483c1ff3257abc30541c51bc66bb7939cecddd738e1734efbb3b75643e"
  version "3.20.3"
  license "MIT"

  def install
    bin.install "mp3rgain"
  end

  test do
    assert_match "mp3rgain", shell_output("#{bin}/mp3rgain -v")
  end
end
