class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.1/agy-swap_v3.1.1_darwin_arm64"
      sha256 "000d00bfd22c9c368da4edff213bbacb7444d9fcc4415b1bb53c727469c8d1cd"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.1/agy-swap_v3.1.1_darwin_amd64"
      sha256 "d5a3ea55668d167004bf2d254c38be139a3a8774298eddda7d01d4beeb93382b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.1/agy-swap_v3.1.1_linux_arm64"
      sha256 "a10d3a6d04d3472a8de8c9c8d67362d131ee3d044055b83952c55924efe5fab0"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.1.1/agy-swap_v3.1.1_linux_amd64"
      sha256 "b87ab538bf0bc39fa00fa5dd6c4274f338b274a32a98081aaffb73016de3b72d"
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
