class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.0.2/agy-swap_v3.0.2_darwin_arm64"
      sha256 "7789097309d908b9845e86e5f8f76cf9bf5dc256104fa9dd297bc2102fefcbcc"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.0.2/agy-swap_v3.0.2_darwin_amd64"
      sha256 "dace3ae29a286cd39cdbb7cc76db5bb3553a41951d089533e8ca1180d836d334"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.0.2/agy-swap_v3.0.2_linux_arm64"
      sha256 "3279708d8ee6586cf055a2734580ac172eb93e347830e88d967442be1583e0d5"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.0.2/agy-swap_v3.0.2_linux_amd64"
      sha256 "619b5330b176b1da9b2a1a80189f9d33269ed78ccc9467c6e76f4d8f5bdf9c07"
    end
  end

  def install
    binary = Dir["agy-swap_v#{version}_*"].first
    bin.install binary => "agy-swap"
  end

  test do
    assert_match "agy-swap v#{version}", shell_output("#{bin}/agy-swap --version")
  end
end
