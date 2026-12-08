# Written by the CLI's release workflow for cli/v0.1.0-rc.9. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.9"
  license "AGPL-3.0-only"

  conflicts_with "bursar", because: "both install a bursar binary"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.9/bursar_0.1.0-rc.9_darwin_arm64.tar.gz"
      sha256 "aca9fde236b81f1b2b01974dedc346fa0e9253255adb760ecd5215ba64dee848"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.9/bursar_0.1.0-rc.9_darwin_amd64.tar.gz"
      sha256 "712c58f7e2271d365bd6ec2a1fb44de39ae01eb0f1ff10feb6eac49c43a3c6af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.9/bursar_0.1.0-rc.9_linux_arm64.tar.gz"
      sha256 "cc7ec547976d56399ded6df3438d390b95d3a9422ac9f59d542df846a59a4c81"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.9/bursar_0.1.0-rc.9_linux_amd64.tar.gz"
      sha256 "ea94be49a7bc9e12bf9f545fbe2a14520d454419475f5a5523e8b2216aca2bea"
    end
  end

  def install
    bin.install "bursar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bursar version")
  end
end
