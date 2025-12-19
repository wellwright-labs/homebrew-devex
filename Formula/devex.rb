class Devex < Formula
  desc "CLI for structured developer self-experimentation"
  homepage "https://github.com/wellwright-labs/devex"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-arm64"
      sha256 "aaea75a77a98e4fc465810bbe75679b1a02cbb6124a0cd7c47e3d8fbf9a7a75d"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-x64"
      sha256 "dba209a9132eebf205376c5001f5f08940d8410fcf69a74d884c3ed56551283a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-arm64"
      sha256 "a442ece95c7e1ac4a52437d4c3a98a2c2734e78ab4581bbecc510de23e4af561"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-x64"
      sha256 "6ccd92f81887cfcb071e32d158bc7f978042a0f54a13a75c725ce554fc7edc82"
    end
  end

  def install
    binary_name = stable.url.split("/").last
    bin.install binary_name => "devex"
  end

  test do
    assert_match "devex v#{version}", shell_output("#{bin}/devex --version")
  end
end
