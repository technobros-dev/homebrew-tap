# Written by the CLI's release workflow for cli/v0.1.0-rc.12. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.12"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.12/bursar_0.1.0-rc.12_darwin_arm64.tar.gz"
      sha256 "b8106fcba0ca06e791a68a641d953831651102cb5c552804c8229e3dc3ebaa7f"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.12/bursar_0.1.0-rc.12_darwin_amd64.tar.gz"
      sha256 "897f5e479682ffcfc85b952c19fa35206565511d0143ff956f572a6198de21a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.12/bursar_0.1.0-rc.12_linux_arm64.tar.gz"
      sha256 "e4fbf98c7cfc42b924c3b80b401dae9007d9c7450d0db9f846727a529763104d"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.12/bursar_0.1.0-rc.12_linux_amd64.tar.gz"
      sha256 "b6f666e52a05f4ed6cbaafebfe7d606296634f2ba8582ba07a602ebd6c78fece"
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
