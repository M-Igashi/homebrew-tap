class Baken < Formula
  desc "Audio loudness analyzer and gain adjustment tool for mastering and DJ workflows"
  homepage "https://github.com/M-Igashi/baken"
  url "https://github.com/M-Igashi/baken/releases/download/v4.20.1/baken-v4.20.1-macos-universal.tar.gz"
  sha256 "aa7a66cb4b7214d8c9c315148a299ebda6afb29569d5f33ca1cda0d78c8a774a"
  version "4.20.1"
  license "MIT"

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
