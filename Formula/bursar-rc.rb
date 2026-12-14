# Written by the CLI's release workflow for cli/v0.1.0-rc.18. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.18"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.18/bursar_0.1.0-rc.18_darwin_arm64.tar.gz"
      sha256 "a1d56d588a70f029cbf4f36893c0b04812d78a89051c02ec91b75fd3e47a1896"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.18/bursar_0.1.0-rc.18_darwin_amd64.tar.gz"
      sha256 "d4df97a47386032da730db1ff6f871e694b026123ba783d8324fc1b7a4aab2d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.18/bursar_0.1.0-rc.18_linux_arm64.tar.gz"
      sha256 "93a936c0e4dbee69bc4a24c4a6cf515bac372d2373a44bd375d26f068c841158"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.18/bursar_0.1.0-rc.18_linux_amd64.tar.gz"
      sha256 "add81c5beae2f9018be167d7b362911d616c567aee479c6efddb7cc0e505b958"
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
