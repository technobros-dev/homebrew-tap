# Written by the CLI's release workflow for cli/v0.1.0-rc.16. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.16"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.16/bursar_0.1.0-rc.16_darwin_arm64.tar.gz"
      sha256 "1ff455e03288668fe9717c88ba7fbeff3836a3a25175ab0427d01b58099c8063"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.16/bursar_0.1.0-rc.16_darwin_amd64.tar.gz"
      sha256 "f43bb2ba408f8bb280d576181dfb42d8c7ee37f798c44c0acf49f1b6f422fee7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.16/bursar_0.1.0-rc.16_linux_arm64.tar.gz"
      sha256 "0a70246b08a1e96eec99053737539bc7962938cafccc142f688f7985b7c45b00"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.16/bursar_0.1.0-rc.16_linux_amd64.tar.gz"
      sha256 "2bcb1e1ce70447df829267296916fe0c47d41fe838836185e333d9c0956ab55a"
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
