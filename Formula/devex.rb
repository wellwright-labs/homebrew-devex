class Devex < Formula
  desc "CLI for structured developer self-experimentation"
  homepage "https://github.com/wellwright-labs/devex"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-arm64"
      sha256 "b49198616f194516f0da3f2831f6dd92880e47fb1a2b0883f2cce61f332450ab"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-x64"
      sha256 "a336109853e6fe5b20e74593ed105fe80f086ce02367a19514aa13cdaa85c8aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-arm64"
      sha256 "370c7a308d3b201458940d5a5cba391b86c3643e6c917a3f5bca76ee45f72767"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-x64"
      sha256 "400033cf514fe9d9dac0c2fe496b0ac21c3e859c9b836c5758e3b9b4b0d24596"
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
