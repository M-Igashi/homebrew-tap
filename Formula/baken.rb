class Baken < Formula
  desc "Audio loudness analyzer and gain adjustment tool for mastering and DJ workflows"
  homepage "https://github.com/M-Igashi/baken"
  url "https://github.com/M-Igashi/baken/releases/download/v4.20.0/baken-v4.20.0-macos-universal.tar.gz"
  sha256 "d96dbcebfea5c061f809bb9d91fd33eed9c9c0c029e00c1e3b0b1a6d04a9c19d"
  version "4.20.0"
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
