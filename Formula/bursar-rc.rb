# Written by the CLI's release workflow for cli/v0.1.0-rc.27. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.27"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.27/bursar_0.1.0-rc.27_darwin_arm64.tar.gz"
      sha256 "df4fdc0cd2eb2dc2cd55fe3d728a0e144ae32eab89cda545a6b08219cf281f7e"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.27/bursar_0.1.0-rc.27_darwin_amd64.tar.gz"
      sha256 "67da88433c63144d92d62026f82d0067123a1b8216ebfb30d213c258003f6bda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.27/bursar_0.1.0-rc.27_linux_arm64.tar.gz"
      sha256 "61450c6e946bd946848a6c3e498a6b3ae002333603b28a52d716749f441abff8"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.27/bursar_0.1.0-rc.27_linux_amd64.tar.gz"
      sha256 "bac997f083a43b1c21e2c536154abc654736979ff670a4018f911e2fc85ce979"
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
