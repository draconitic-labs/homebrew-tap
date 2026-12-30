class Colchis < Formula
  desc "Read web pages and PDFs, search named sites, query 44 public data sources"
  homepage "https://draconitic.com/colchis"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.0/colchis-macos-arm64.tar.gz"
      sha256 "e45dbefba7cfdefd6ae862d7957144e9f44374ac5d96b3e922e1e2fa1f9f7941"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.0/colchis-macos-x86_64.tar.gz"
      sha256 "a6201d1dd94adaf197c39db95fa78722814e4e29cb456357460eb2bf652b39bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.0/colchis-linux-arm64.tar.gz"
      sha256 "d9e72cb20d24f7310bb4066bb485f3ab60b0eca506886940a9e08998d5e887e6"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.0/colchis-linux-x86_64.tar.gz"
      sha256 "4192a45e804b3ec7ebf26fdcb90649c4f43207c2f13c422d3a5f19a0035ef47d"
    end
  end

  def install
    bin.install "colchis"
    doc.install "README.md", "DATA_SOURCES.md", "THIRD_PARTY_LICENSES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colchis --version")
    assert_match "pypi.package", shell_output("#{bin}/colchis library pypi")
  end
end
