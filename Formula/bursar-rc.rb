# Written by the CLI's release workflow for cli/v0.1.0-rc.28. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.28"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.28/bursar_0.1.0-rc.28_darwin_arm64.tar.gz"
      sha256 "2fef14d43a3c42eba6719c8b7593794282d9b4a833912590bccd55a45483b51d"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.28/bursar_0.1.0-rc.28_darwin_amd64.tar.gz"
      sha256 "b7e925a29068b34549829baa777399969c57b713d71a68d5705b98b8c25d9d4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.28/bursar_0.1.0-rc.28_linux_arm64.tar.gz"
      sha256 "2248add2a292ddeeb960d1badc5d6359f80c9c33242e145e62e46feabfab5ef6"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.28/bursar_0.1.0-rc.28_linux_amd64.tar.gz"
      sha256 "c85fb577a7fcdc2003532eba0e9a7790c8b49428f9a8d9cf93d31509e80352e7"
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
