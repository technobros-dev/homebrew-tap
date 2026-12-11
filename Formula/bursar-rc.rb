# Written by the CLI's release workflow for cli/v0.1.0-rc.15. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.15"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.15/bursar_0.1.0-rc.15_darwin_arm64.tar.gz"
      sha256 "146cca487852724994674683b3ef1b83cdba52d638727bd469e99164d16928a6"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.15/bursar_0.1.0-rc.15_darwin_amd64.tar.gz"
      sha256 "e01c2b472d628c22675a2c375eb1ea0fb2542b8ca03546f64a016c7928a7afbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.15/bursar_0.1.0-rc.15_linux_arm64.tar.gz"
      sha256 "aaefeada99ff11f0122ab077c735228262140fa545c308b3401a2025b764e49e"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.15/bursar_0.1.0-rc.15_linux_amd64.tar.gz"
      sha256 "f0be89ebba07e52e739ee6db665872c855dcec7f2b8b84b663f5a14603aace39"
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
