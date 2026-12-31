class Colchis < Formula
  desc "Read web pages and PDFs, search named sites, query 44 public data sources"
  homepage "https://draconitic.com/colchis"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.2/colchis-macos-arm64.tar.gz"
      sha256 "57eab6c1509f82bb7441ddd759fd27f821b797e29f22ffed9a4f83624660eb37"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.2/colchis-macos-x86_64.tar.gz"
      sha256 "b1e8f79cb62e2d3f9cf8d3183f8f62d8b5b1de783406fdab895b0769433a5f68"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.2/colchis-linux-arm64.tar.gz"
      sha256 "c501b530c5b9dd7933faf321bfb602658cb5e1ac0030ac3a7bfbb6b361f4adb2"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.3.2/colchis-linux-x86_64.tar.gz"
      sha256 "abf26602020f59801cd001eabbb0d62d39cf0210a43fd9c5f286e2e53632148d"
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
