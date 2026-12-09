class Baken < Formula
  desc "Audio loudness analyzer and gain adjustment tool for mastering and DJ workflows"
  homepage "https://github.com/M-Igashi/baken"
  url "https://github.com/M-Igashi/baken/releases/download/v4.19.0/baken-v4.19.0-macos-universal.tar.gz"
  sha256 "a8bbcca97bc2396dcc64a243bf081f393d722e2340f151f5d10ab3c478dac4fd"
  version "4.19.0"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "lame"

  def install
    bin.install "baken"
    doc.install "LICENSE", "THIRD_PARTY_LICENSES.md"
  end

  def caveats
    <<~EOS
      mp3rgain is now built-in as a library dependency.
      No separate installation required for lossless MP3 gain adjustment.
    EOS
  end

  test do
    assert_match "baken", shell_output("#{bin}/baken --version")
  end
end
