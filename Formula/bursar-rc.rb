# Written by the CLI's release workflow for cli/v0.1.0-rc.10. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.10"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.10/bursar_0.1.0-rc.10_darwin_arm64.tar.gz"
      sha256 "b9dfc75c9e079b7c16990e3fd3c0030674e6dff25ba29daa0e77efe1a684ba62"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.10/bursar_0.1.0-rc.10_darwin_amd64.tar.gz"
      sha256 "628a8549d554083ec5bb94e9e3fe0160c889b7b4fa0e14f77c56b2431998c0e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.10/bursar_0.1.0-rc.10_linux_arm64.tar.gz"
      sha256 "9ebf6fc8db9dd68a0f08e532602b49242fee0fb46dfcfdf44c2c5b9550dc1e95"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.10/bursar_0.1.0-rc.10_linux_amd64.tar.gz"
      sha256 "cfa6c226017d503755cf131c946f5cf5abb371a8da99ac34ebd356970b478f7d"
    end
  end

  def install
    bin.install "bursar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bursar version")
  end
end
