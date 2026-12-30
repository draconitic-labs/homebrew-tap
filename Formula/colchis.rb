class Colchis < Formula
  desc "Read web pages and PDFs, search named sites, query 44 public data sources"
  homepage "https://draconitic.com/colchis"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.2.1/colchis-macos-arm64.tar.gz"
      sha256 "4100fbdc470ee766d485d9cfca0ff191776055b7b0a80c9a224697c5263d4d57"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.2.1/colchis-macos-x86_64.tar.gz"
      sha256 "6961bf084c1f809c748e0ae0a54e8bfdc1ec51e3bd48e64fa916e8a7a049edc1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.2.1/colchis-linux-arm64.tar.gz"
      sha256 "a6fceaf4f8df3c2a5fe82acc43051fad163ea81dd65ae825e4dfd360a2485f61"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.2.1/colchis-linux-x86_64.tar.gz"
      sha256 "0bf09f5e360bb957e1fa635853ffd501ef62709c338fbd049e29975f4bcf5e79"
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
