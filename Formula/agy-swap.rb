class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.2/agy-swap_v3.1.2_darwin_arm64"
      sha256 "41b518626015b883e240c34a2c9e1f919cb8dc5c2377389a673a51b6680870a7"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.2/agy-swap_v3.1.2_darwin_amd64"
      sha256 "6f0e272e6e90758ca250426ce202c1fccfa4c37e1e3045545cd013111ec53fe2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.2/agy-swap_v3.1.2_linux_arm64"
      sha256 "375f30634ce5a237d0e5d8f8e29bfa9626bfa06499c363c11ad9c7f0ccfd5319"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.2/agy-swap_v3.1.2_linux_amd64"
      sha256 "4a59c54ac56fbcb0342d0a2d9d0fdc01b315f608e697359452ad9e7e6fe086c8"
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
