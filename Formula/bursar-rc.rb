# Written by the CLI's release workflow for cli/v0.1.0-rc.13. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.13"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.13/bursar_0.1.0-rc.13_darwin_arm64.tar.gz"
      sha256 "79a4ab3e839790c8bd6644d41582b38f0b2babb81b2e9fed85b7f83ad4d5ea6c"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.13/bursar_0.1.0-rc.13_darwin_amd64.tar.gz"
      sha256 "38d720a952d9a40f59c45b651ca1fc33614ee4c3732ba8918d9b35025ffd106f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.13/bursar_0.1.0-rc.13_linux_arm64.tar.gz"
      sha256 "2f06d3fa16a5f9b0ea746365d51f061936bf413d17c71174e2e8e8a250e90db4"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.13/bursar_0.1.0-rc.13_linux_amd64.tar.gz"
      sha256 "40ec2f729dd6eafd6c70ebfb1d5b9dae18c2fb136d597f4e5b5c97c93aa0a316"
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
