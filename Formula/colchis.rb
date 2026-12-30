class Colchis < Formula
  desc "Read web pages and PDFs, search named sites, query 44 public data sources"
  homepage "https://draconitic.com/colchis"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.2.0/colchis-macos-arm64.tar.gz"
      sha256 "014a45f349e7c0e54354ef309a4ea9278334a3c0fb747cf3d5e2e2e9582e5a32"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.2.0/colchis-macos-x86_64.tar.gz"
      sha256 "e43540432e1f6356cc98fb1e28f52ed48cb18a7fbd1855e55722b1c3dc53bf34"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.2.0/colchis-linux-arm64.tar.gz"
      sha256 "d521235c0f5482e24e5246b9b03609b1f1b37516f841773ec8788ca09f02bcf7"
    end
    on_intel do
      url "https://github.com/draconitic-labs/colchis/releases/download/v0.2.0/colchis-linux-x86_64.tar.gz"
      sha256 "cf4be51e12fbd9aa56691b4c9f0977bd5208fb554a3ee35138e4434b9273ddbe"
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
