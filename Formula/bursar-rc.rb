# Written by the CLI's release workflow for cli/v0.1.0-rc.34. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.34"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.34/bursar_0.1.0-rc.34_darwin_arm64.tar.gz"
      sha256 "71699c099a0d2b9eb21c0c47f49c5614e9f112c46b36bd482ee191e9c6032e42"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.34/bursar_0.1.0-rc.34_darwin_amd64.tar.gz"
      sha256 "55f3e80402e66ca54c71c6c998723c0af07b7a337d924f0da7cf03951f504105"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.34/bursar_0.1.0-rc.34_linux_arm64.tar.gz"
      sha256 "c79b2a5653c897097066e7d126a148af3f7641f43bd91d1a10bff4f40cc1fe70"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.34/bursar_0.1.0-rc.34_linux_amd64.tar.gz"
      sha256 "e2a367b02bab92cea678713e06b37cd85c4dfe51131c4e87ec812ed33f8af7d6"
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
