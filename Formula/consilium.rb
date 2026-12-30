class Consilium < Formula
  desc "Chat with models on this computer and with other AI tools"
  homepage "https://draconitic.com/consilium/"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/draconitic-labs/consilium/releases/download/v0.3.0/consilium-0.3.0-macos-arm64.tar.gz"
      sha256 "a7a99c027aca76befbc4df7269d233293bebe50fe5a94447cdd3eac7e8403036"
    end
    on_intel do
      url "https://github.com/draconitic-labs/consilium/releases/download/v0.3.0/consilium-0.3.0-macos-x86_64.tar.gz"
      sha256 "71cf7db0627d7d7a88d529d970151d3b0d4a27559a0990eca9bfcfbe7fa3f23e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/draconitic-labs/consilium/releases/download/v0.3.0/consilium-0.3.0-linux-aarch64.tar.gz"
      sha256 "2286f5cbd2a31694cb0b28d88b36ee9d713bb0c77c5b3091def8107ac633369c"
    end
    on_intel do
      url "https://github.com/draconitic-labs/consilium/releases/download/v0.3.0/consilium-0.3.0-linux-x86_64.tar.gz"
      sha256 "a0c955d9f6666a68cb5d8e456345ba35343a41e48f519134aeed19387913b6c8"
    end
  end

  def install
    if OS.mac?
      prefix.install "Consilium.app"
      bin.install_symlink prefix/"Consilium.app/Contents/MacOS/consilium"
    else
      bin.install "bin/consilium"
      share.install Dir["share/*"]
    end
  end

  def caveats
    on_macos do
      <<~EOS
        Start it with `consilium`. To have it in Applications:
          ln -s #{opt_prefix}/Consilium.app ~/Applications/
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/consilium --version")
  end
end
