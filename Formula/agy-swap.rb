class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.0/agy-swap_v3.1.0_darwin_arm64"
      sha256 "e04490a34f8dc7b0693ae49e7733221195db2d5f3f51ca62e38bd602a906e299"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.0/agy-swap_v3.1.0_darwin_amd64"
      sha256 "07e4a44c11805d5d08e9701c5f51699f7eb73c54f68bd56e00041b260c7d4a32"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.0/agy-swap_v3.1.0_linux_arm64"
      sha256 "0f6148c795557566d67068f202b52cd8164305720e04628e460eb4862cf37df1"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.0/agy-swap_v3.1.0_linux_amd64"
      sha256 "5d64159e25b497953bf5858264f41b0430dfc1bb2435de7f7d4ef1f95d126351"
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
