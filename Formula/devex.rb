class Devex < Formula
  desc "CLI for structured developer self-experimentation"
  homepage "https://github.com/wellwright-labs/devex"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-arm64"
      sha256 "677d4b858c4776516da261c69e09e2c3b401935fe837102b1fbf0d66fddfaea5"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-macos-x64"
      sha256 "fcf9f0218fbaf583d25d6238e45d77d28de5bffeb19eb2389787ac353d48c3af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-arm64"
      sha256 "b46ddd157977131ba60d31b76c0e4a168e3045df93479f0750e5ef296ba4ec11"
    end
    on_intel do
      url "https://github.com/wellwright-labs/devex/releases/download/v#{version}/devex-linux-x64"
      sha256 "e430c3666e67d36e0243fa036bbd8d610c1ac2b261f482c7f3373887659ed13e"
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
