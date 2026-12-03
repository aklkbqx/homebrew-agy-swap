class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.0.1/agy-swap_v3.0.1_darwin_arm64"
      sha256 "0622cb7f8b5701d41d2703f5b77f213f4dd7116c9dd216c0bb9f9b6e3a48bdb7"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.0.1/agy-swap_v3.0.1_darwin_amd64"
      sha256 "234d8f0d7b96bb0a65d68e8a74d5977c7c8f7b7eae418c7a22a621301f479c15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.0.1/agy-swap_v3.0.1_linux_arm64"
      sha256 "5ec8c953cc9c2b2ea4f7f8ad37d438d1c5307ab5f41b4f89e1e63fbfa3af2dd4"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.0.1/agy-swap_v3.0.1_linux_amd64"
      sha256 "7a9ed34e5a492a7e3d91899f0081ba53989d026794c67ac7c4c6d174f5066747"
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
