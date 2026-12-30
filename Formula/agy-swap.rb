class AgySwap < Formula
  desc "Switch Google Antigravity CLI and IDE accounts and monitor model quotas"
  homepage "https://agy-swap.aklkbqx.com"
  version "3.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.3.0/agy-swap_v3.3.0_darwin_arm64"
      sha256 "08301032b7d42fc0c6b7379d98e24df36327855f75ece6781c940bfab68cb8ac"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.3.0/agy-swap_v3.3.0_darwin_amd64"
      sha256 "ca96ec0b9feea0256aeb0056682fe640f984ee047a60acd41c222dd84f07dcf3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.3.0/agy-swap_v3.3.0_linux_arm64"
      sha256 "fb014d04ea628051c1e844b8b469650d8b7ec4ea2ee1697cc9d18e63e4a31bd4"
    else
      url "https://github.com/aklkbqx/agy-swap/releases/download/v3.3.0/agy-swap_v3.3.0_linux_amd64"
      sha256 "d7af478d24786fb18d76de2d6b4e0a8412f46799d99b44b6b82ec1e965f5076f"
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
