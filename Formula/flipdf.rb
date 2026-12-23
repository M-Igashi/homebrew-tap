class Flipdf < Formula
  desc "Merge duplex-scanned PDFs into proper page order"
  homepage "https://github.com/M-Igashi/flipdf"
  url "https://github.com/M-Igashi/flipdf/releases/download/v1.0.8/flipdf-v1.0.8-macos.tar.gz"
  sha256 "f8723b993c9cdcbabb0cad31ffccddd01d427d35cdfddd432a72047a1c6a6eeb"
  version "1.0.8"
  license "MIT"

  depends_on "qpdf"

  def install
    bin.install "flipdf"
  end

  test do
    assert_match "flipdf", shell_output("#{bin}/flipdf --help")
  end
end
