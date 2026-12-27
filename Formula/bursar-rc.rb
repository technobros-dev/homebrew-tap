# Written by the CLI's release workflow for cli/v0.1.0-rc.31. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.31"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.31/bursar_0.1.0-rc.31_darwin_arm64.tar.gz"
      sha256 "d0a1f1015dc682b49701c2e38a28b4a980a7e17262df66de017e157c1be21d35"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.31/bursar_0.1.0-rc.31_darwin_amd64.tar.gz"
      sha256 "fc1df16d84a2b577b17a3fdea4a8a4d66f7d68f16aec82b8bc5fa97b892c1802"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.31/bursar_0.1.0-rc.31_linux_arm64.tar.gz"
      sha256 "042e891ebb628b36ad4b7e56b17ca6c4c55366df7ee997eb9701111d0561651b"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.31/bursar_0.1.0-rc.31_linux_amd64.tar.gz"
      sha256 "57e0af0eb367b4f5432ea14e14121325b1287f25b4cbc1fd34a5d448fcd5e567"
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
