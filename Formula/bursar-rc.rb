# Written by the CLI's release workflow for cli/v0.1.0-rc.35. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.35"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.35/bursar_0.1.0-rc.35_darwin_arm64.tar.gz"
      sha256 "c47cc06814052f8a97e9c27318819b2307deb65d450cdada0c935e02689a8e9b"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.35/bursar_0.1.0-rc.35_darwin_amd64.tar.gz"
      sha256 "8dba9ef39ebb304217099cf037bca710c46c5bf24c85be3e6deb510f8b925c04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.35/bursar_0.1.0-rc.35_linux_arm64.tar.gz"
      sha256 "278881d62b2681619b17e889c6154f60167b2ca4109ec7871fe790a220d199d1"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.35/bursar_0.1.0-rc.35_linux_amd64.tar.gz"
      sha256 "a7f411f79f1298eb9b9bb2bcd99ca1bc4e5e2cfaa83c1a07a494fe55c7294cba"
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
