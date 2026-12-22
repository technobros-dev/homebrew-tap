# Written by the CLI's release workflow for cli/v0.1.0-rc.26. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.26"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.26/bursar_0.1.0-rc.26_darwin_arm64.tar.gz"
      sha256 "24f8fb53e715c93404b68e1b555d2c49a819ecf2625cf1414c502de231ccc5d7"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.26/bursar_0.1.0-rc.26_darwin_amd64.tar.gz"
      sha256 "0914799a614b1b8e57d43636597bd71cadec3215bb5fc4b65ab8f8d50d3758bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.26/bursar_0.1.0-rc.26_linux_arm64.tar.gz"
      sha256 "de93f518d1b9544519a928b2c7bc539866e29549b3fb9a59207255ddc2999895"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.26/bursar_0.1.0-rc.26_linux_amd64.tar.gz"
      sha256 "6abca55bf47322af46b9323f8f5d3e9d300ba6b63d3369c38f5e0d47c0b91eff"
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
