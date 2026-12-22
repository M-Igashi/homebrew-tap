class Mp3rgain < Formula
  desc "Lossless MP3/M4A volume adjustment - a modern mp3gain replacement written in Rust"
  homepage "https://mp3rgain.tyna.ninja/"
  url "https://github.com/M-Igashi/mp3rgain/releases/download/v3.20.2/mp3rgain-v3.20.2-macos-universal.tar.gz"
  sha256 "ac43db0b08beaff1a92754e063533256e3965060db855ba6b63148f5784e9a4a"
  version "3.20.2"
  license "MIT"

  def install
    bin.install "mp3rgain"
  end

  test do
    assert_match "mp3rgain", shell_output("#{bin}/mp3rgain -v")
  end
end
