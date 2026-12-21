# Written by the CLI's release workflow for cli/v0.1.0-rc.25. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.25"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.25/bursar_0.1.0-rc.25_darwin_arm64.tar.gz"
      sha256 "ce4b6b24f0e12106a39a811e75b77594bd8375338163082301a1d84e5014752e"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.25/bursar_0.1.0-rc.25_darwin_amd64.tar.gz"
      sha256 "bf2c52a4056663fd6d347daf38bc8349f41502dfbb22094e18470b2ce93ec56f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.25/bursar_0.1.0-rc.25_linux_arm64.tar.gz"
      sha256 "d94dfde5326c244c31c21ac40a5fd38cbd1a837c18cfe871711ac494433c36b4"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.25/bursar_0.1.0-rc.25_linux_amd64.tar.gz"
      sha256 "c7809e23910e6fa81e50b843e4e6271bc1e5ad8c85abf3bad10b8e2eebd42007"
    end
  end

  def install
    bin.install "bursar"
    generate_completions_from_executable(bin/"bursar", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bursar version")
  end
end
