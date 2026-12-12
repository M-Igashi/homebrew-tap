class Mp3rgain < Formula
  desc "Lossless MP3/M4A volume adjustment - a modern mp3gain replacement written in Rust"
  homepage "https://mp3rgain.tyna.ninja/"
  url "https://github.com/M-Igashi/mp3rgain/releases/download/v3.20.0/mp3rgain-v3.20.0-macos-universal.tar.gz"
  sha256 "a3934534b0cee633eafd8943bc8c24fcb956901702d4a0dd33e6f90b97951250"
  version "3.20.0"
  license "MIT"

  def install
    bin.install "mp3rgain"
  end

  test do
    assert_match "mp3rgain", shell_output("#{bin}/mp3rgain -v")
  end
end
