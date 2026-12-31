class Colchis < Formula
  desc "Read web pages and PDFs, search named sites, query 44 public data sources"
  homepage "https://draconitic.com/colchis"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.3/colchis-macos-arm64.tar.gz"
      sha256 "259384412e8ae6edb78125c2ae734e662ae73cfb8e1c2569298f8e084f49fb9f"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.3/colchis-macos-x86_64.tar.gz"
      sha256 "be668993811a0db91aa1ff8982192abe4c2386b162aa229e3a3a9481ebf1c5d7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.3/colchis-linux-arm64.tar.gz"
      sha256 "871c03938c74e26f3b6660465a4a38605d751cfd0f54cbdd4c218a048a124341"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.3/colchis-linux-x86_64.tar.gz"
      sha256 "bdeb3fe45d0ddfdab77c24f3eeb7aa7d06cef53205f8b14ff5636a77557dc13b"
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
