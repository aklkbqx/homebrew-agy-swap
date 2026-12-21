class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.2.0/agy-swap_v3.2.0_darwin_arm64"
      sha256 "95b3eef7b237a4d243b412a32902ca2a670358d1868e8ede16cdb64b0085c08e"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.2.0/agy-swap_v3.2.0_darwin_amd64"
      sha256 "ae8074942e1a8700dcfca6fe075644939122118118ca6dfba8dde56504b70b3f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.2.0/agy-swap_v3.2.0_linux_arm64"
      sha256 "e6f7f0588b072c5c33154663cceaa7b8f41186d2b56648e5f7b2c0dc315996c5"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.2.0/agy-swap_v3.2.0_linux_amd64"
      sha256 "680750ec4c487b6f62aab4c3c8665482ad11eef501f19614fde1d7b9176084cb"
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
