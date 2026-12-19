# Written by the CLI's release workflow for cli/v0.1.0-rc.22. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.22"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.22/bursar_0.1.0-rc.22_darwin_arm64.tar.gz"
      sha256 "a2158f27f863638d5d72970a4fa21395c9c036db73c613aaa29f3b23e936a4bd"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.22/bursar_0.1.0-rc.22_darwin_amd64.tar.gz"
      sha256 "6bfd1ba12f00619a28a5ea784795afd247b470f5f706a92ab4cb81a5045c98af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.22/bursar_0.1.0-rc.22_linux_arm64.tar.gz"
      sha256 "5dc510ad261ed7636dd1500d02d2c025aeac2be669366975d0ed2b4748321406"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.22/bursar_0.1.0-rc.22_linux_amd64.tar.gz"
      sha256 "879de4585420fa1c85357af93aea3b44e09e8465879181af856d78673970cdc1"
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
