class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.2.1/agy-swap_v3.2.1_darwin_arm64"
      sha256 "9fd6ca5cf9fb03f04eb6b4ccfc71131c7b647ed0f6821eb1bc6844710847297a"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.2.1/agy-swap_v3.2.1_darwin_amd64"
      sha256 "f754953161d75ded048cbbcaa27dd3183169ca92a66f9bbbf95d01e93c8ff9f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.2.1/agy-swap_v3.2.1_linux_arm64"
      sha256 "fced96f914602b08c165ea0ebd12a69a58ed1cf92435e68217c771e4910cac74"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.2.1/agy-swap_v3.2.1_linux_amd64"
      sha256 "a915b2f6b79f9257b291f59b1b6474d86b3683118ccff5b03fce2f0d275b5bbe"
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
