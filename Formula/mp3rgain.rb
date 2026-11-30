class Mp3rgain < Formula
  desc "Lossless MP3/M4A volume adjustment - a modern mp3gain replacement written in Rust"
  homepage "https://mp3rgain.tyna.ninja/"
  url "https://github.com/M-Igashi/mp3rgain/releases/download/v3.18.0/mp3rgain-v3.18.0-macos-universal.tar.gz"
  sha256 "cea4d72fc5a0099472a400c9daaca4798c61c89ad23457f9db7966044d23bb86"
  version "3.18.0"
  license "MIT"

  def install
    bin.install "mp3rgain"
  end

  test do
    assert_match "mp3rgain", shell_output("#{bin}/mp3rgain -v")
  end
end
