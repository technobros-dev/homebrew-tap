# Written by the CLI's release workflow for cli/v0.1.0-rc.32. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.32"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.32/bursar_0.1.0-rc.32_darwin_arm64.tar.gz"
      sha256 "95561228007fae29bda3868ee4c7b11aa880e63bddafd8f2457a3c094e861012"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.32/bursar_0.1.0-rc.32_darwin_amd64.tar.gz"
      sha256 "9af7e373fef384ea01b31ac233f1c7cda25ec4fa3718e5d2b671d535131470ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.32/bursar_0.1.0-rc.32_linux_arm64.tar.gz"
      sha256 "8d118919118336846351c0f9b81d6564e93683a0e57af537cd6d6baba367778c"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.32/bursar_0.1.0-rc.32_linux_amd64.tar.gz"
      sha256 "8eaa0eff0a78a31574183bb1eb558eddbf03cf02b3fbba5b8707db14ae04799b"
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
