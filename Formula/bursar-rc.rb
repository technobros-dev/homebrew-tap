# Written by the CLI's release workflow for cli/v0.1.0-rc.20. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.20"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.20/bursar_0.1.0-rc.20_darwin_arm64.tar.gz"
      sha256 "669a66717ffb444d6c2d16e549be0789f9ee2ee97579f742043fa4309cf07d2d"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.20/bursar_0.1.0-rc.20_darwin_amd64.tar.gz"
      sha256 "71297a4ad02c4a18ca095fe9031c26786cfa0b56d258659438fc0710c5b84ae5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.20/bursar_0.1.0-rc.20_linux_arm64.tar.gz"
      sha256 "3c3dda640794c6c9c8cf93d9fbd07669c2d62e769591a699faa3f29e332db7d1"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.20/bursar_0.1.0-rc.20_linux_amd64.tar.gz"
      sha256 "61830142cec31d92465226b251e4c25cde198ad34b349ff0085269e61a454638"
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
