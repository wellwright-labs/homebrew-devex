class Devex < Formula
  desc "CLI for structured developer self-experimentation"
  homepage "https://github.com/wellwright-labs/devex"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-arm64"
      sha256 "a8f43f0e289c1f47758a1996a929be189b6d6d52c9be5697b09b33b78c91bc89"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-x64"
      sha256 "e4c2f15095233024ab057dd92429ac60baac64686bf27a60ce2624205cada6aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-arm64"
      sha256 "3473d86de1f01988751a28a62b8be248a830140d5e0f610879d2dd2fd399c2cc"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-x64"
      sha256 "1720c28a1f61da618d0137763ae732eaa4060760e97460b9f5a68094c31a8b95"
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
