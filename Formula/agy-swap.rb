class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.3/agy-swap_v3.1.3_darwin_arm64"
      sha256 "77c3f216151b4608acb19a0681c83de429836c30e2abe9d513cdf7e5673e3636"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.3/agy-swap_v3.1.3_darwin_amd64"
      sha256 "a873a0705a0930becc32e95ce7ab4763d3af184ed3fe6b821e3cc5e8d0a77d27"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.3/agy-swap_v3.1.3_linux_arm64"
      sha256 "9ae6da787a40c29591f0a125321004bebf7b0ca1120909773b998e887015b3d6"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.3/agy-swap_v3.1.3_linux_amd64"
      sha256 "09ee6690271d38d9b816dc5a96f9fd20dbcdc49edac454064eab4e8b51fa0899"
    end
  end

  def install
    binary = Dir["agy-swap_v#{version}_*"].first
    bin.install binary => "agy-swap"
    bin.install_symlink "agy-swap" => "agy-statusline"
  end

  test do
    assert_match "agy-swap v#{version}", shell_output("#{bin}/agy-swap --version")
  end
end
