# Written by the CLI's release workflow for cli/v0.1.0-rc.11. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.11"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.11/bursar_0.1.0-rc.11_darwin_arm64.tar.gz"
      sha256 "485e2516e5027e1396714473e82bf3216272cf42a435960781c3024ee2caea21"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.11/bursar_0.1.0-rc.11_darwin_amd64.tar.gz"
      sha256 "f3c4ff29a0b18572ad5f75d5f40dfbaeeba7bdb1960441fc9aa7ec37232151a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.11/bursar_0.1.0-rc.11_linux_arm64.tar.gz"
      sha256 "7b4ed05db58fc4a7b3683bb97833cbf7488153f27d9a4c8d843849e374ce4376"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.11/bursar_0.1.0-rc.11_linux_amd64.tar.gz"
      sha256 "63063f1a90bf5493f74300893732f60e81f4a9a5e40ceff574a2818259ae6a7e"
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
