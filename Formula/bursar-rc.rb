# Written by the CLI's release workflow for cli/v0.1.0-rc.14. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.14"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.14/bursar_0.1.0-rc.14_darwin_arm64.tar.gz"
      sha256 "1eac74516c6f03b9f5bf9860917870da468cc4ca0bf3cba037e4e89e4f51804d"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.14/bursar_0.1.0-rc.14_darwin_amd64.tar.gz"
      sha256 "476d8571e2ce889ae487f86e26d93abdeeb3cf9941b55a06ab0f513a5759fed5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.14/bursar_0.1.0-rc.14_linux_arm64.tar.gz"
      sha256 "e83bb07c250b5b3e73051ca758c0e449be986fbb8941f438e9b92d84ce5e0583"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.14/bursar_0.1.0-rc.14_linux_amd64.tar.gz"
      sha256 "ed85bbec0d9c8fa65ab5867eff17f6aacff0636b649872d59320cf32012abe59"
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
