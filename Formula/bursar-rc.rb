# Written by the CLI's release workflow for cli/v0.1.0-rc.19. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.19"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.19/bursar_0.1.0-rc.19_darwin_arm64.tar.gz"
      sha256 "068064efb5d46fd2901819e96b18d91be29cc4c23dcccb891c8997358c2b8ef9"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.19/bursar_0.1.0-rc.19_darwin_amd64.tar.gz"
      sha256 "1f0afd423bfd2e87db57548834730cf5610db48c3cb872d6dfeef162d549bcc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.19/bursar_0.1.0-rc.19_linux_arm64.tar.gz"
      sha256 "898b65a5e26a44eec9338b6ed64ce6d07c8bfd3d92efc622e6e21f8f845db1ca"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.19/bursar_0.1.0-rc.19_linux_amd64.tar.gz"
      sha256 "8b0521afe05a7ab15833a77a90d7c132fdd51dc4b4d44c2449f6d60b433481ae"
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
