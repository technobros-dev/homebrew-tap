# Written by the CLI's release workflow for cli/v0.1.0-rc.21. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.21"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.21/bursar_0.1.0-rc.21_darwin_arm64.tar.gz"
      sha256 "647c8cc3455684c25668f4a16345ae403847c80af37f96cddc4ad2285bd312f7"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.21/bursar_0.1.0-rc.21_darwin_amd64.tar.gz"
      sha256 "1339bb2da39c4aeb2da2c1f04c8bc0c6c3cbb811870ede555f088e36de53d47e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.21/bursar_0.1.0-rc.21_linux_arm64.tar.gz"
      sha256 "4c52b03ad9bf50b505897e0df441d867aa197caf9496e966a2b470d4e2fdb87e"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.21/bursar_0.1.0-rc.21_linux_amd64.tar.gz"
      sha256 "231be61a42ff8c32b672187cbe9af48ec7459e34ca6e2851993602cb6762891a"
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
