# Written by the CLI's release workflow for cli/v0.1.0-rc.29. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.29"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.29/bursar_0.1.0-rc.29_darwin_arm64.tar.gz"
      sha256 "15fad4e0a97db2d3a231322ca9c584174ccde531c3dc0de66b284e79e92a4a5d"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.29/bursar_0.1.0-rc.29_darwin_amd64.tar.gz"
      sha256 "dda811b6977d4684430bc7c2015f5f945fff73e418470457d9bd7fed95de7cc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.29/bursar_0.1.0-rc.29_linux_arm64.tar.gz"
      sha256 "e71921b41d005ce6d9859ea890920f5fdfc32c61ebc113bcd9d6bafa13456ecb"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.29/bursar_0.1.0-rc.29_linux_amd64.tar.gz"
      sha256 "3893be2f201d87a773c11f6a59a909cea91be2b0b3aab9d013a7d620448b733c"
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
