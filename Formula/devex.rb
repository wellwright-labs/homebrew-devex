class Devex < Formula
  desc "CLI for structured developer self-experimentation"
  homepage "https://github.com/wellwright-labs/devex"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-arm64"
      sha256 "a2c078b323406f1353714452777479fbe43553bcb2efa1e3bbb8a6ba1d6f8339"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-x64"
      sha256 "c365cdbf25785d13ac0cde3199ab715eff9ce9f30fd5f4161b63891459bd372e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-arm64"
      sha256 "c004babc1e9dc0a74b037d7743be8f5e05927b402e409ad9460c82937487462a"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-x64"
      sha256 "e72f646cd9d46a438858479a55bd46f312162937184fc6d27cec52d689faca5e"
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
