class Mp3rgain < Formula
  desc "Lossless MP3/M4A volume adjustment - a modern mp3gain replacement written in Rust"
  homepage "https://mp3rgain.tyna.ninja/"
  url "https://github.com/M-Igashi/mp3rgain/releases/download/v3.20.1/mp3rgain-v3.20.1-macos-universal.tar.gz"
  sha256 "870c693f1f994039b5749fa4fb71a4d3d57df69f2b6e6c2a7efbfd1b8e18259f"
  version "3.20.1"
  license "MIT"

  def install
    bin.install "mp3rgain"
  end

  test do
    assert_match "mp3rgain", shell_output("#{bin}/mp3rgain -v")
  end
end
