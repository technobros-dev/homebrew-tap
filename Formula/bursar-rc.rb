# Written by the CLI's release workflow for cli/v0.1.0-rc.23. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.23"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.23/bursar_0.1.0-rc.23_darwin_arm64.tar.gz"
      sha256 "bddb02bab80455145ad5a1277a84a3bf4fe6269d9e64d114b5c9d9c3b694821d"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.23/bursar_0.1.0-rc.23_darwin_amd64.tar.gz"
      sha256 "5f05e7fdaca5a91a326beb391201aa95643c1139639084031a8a43639f943e3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.23/bursar_0.1.0-rc.23_linux_arm64.tar.gz"
      sha256 "723d11028097426be37541bfa57ff33d491093ba103c04d936130331efedd3d3"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.23/bursar_0.1.0-rc.23_linux_amd64.tar.gz"
      sha256 "e35a53d6e7f7ff83a97fba38a433c8fe127bb36bc7becd7a77c3ac21bb75cedc"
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
