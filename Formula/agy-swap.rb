class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.3.1/agy-swap_v3.3.1_darwin_arm64"
      sha256 "f7075b473b4836ed79124e09fdae273214691d1c0ac465e16854847530a55dcb"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.3.1/agy-swap_v3.3.1_darwin_amd64"
      sha256 "3a054f35e6f583cf05ad9776350f7f0cf50baca9860e7bc34ee6fce5c12f1430"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.3.1/agy-swap_v3.3.1_linux_arm64"
      sha256 "f245d89a518210714fea815713207447944821c24bda70090764814a44498a41"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.3.1/agy-swap_v3.3.1_linux_amd64"
      sha256 "4dff280b2c1f5ba2d5eb1469462d49b78f79071992bb9b6a399b39247aef5949"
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
