# Written by the CLI's release workflow for cli/v0.1.0-rc.30. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.30"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.30/bursar_0.1.0-rc.30_darwin_arm64.tar.gz"
      sha256 "f756ac96e5dbf2a214699aa8be3f7839118fce02da0e67e46a1f7db00d3d67f8"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.30/bursar_0.1.0-rc.30_darwin_amd64.tar.gz"
      sha256 "a8e9c689472ace79d7573002c901c14ed55e7e42b2f28a497628dc9b0ef3da9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.30/bursar_0.1.0-rc.30_linux_arm64.tar.gz"
      sha256 "95da8f4f2a7c8652789179dff30c4fbac0891ae70c537d65305cf86822e371d8"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.30/bursar_0.1.0-rc.30_linux_amd64.tar.gz"
      sha256 "7c323a975a65159724339617c34c31068581e132dfa9915c180398406fd82dea"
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
