# Written by the CLI's release workflow for cli/v0.1.0-rc.17. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.17"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.17/bursar_0.1.0-rc.17_darwin_arm64.tar.gz"
      sha256 "0d418b4c9ef9c55927cc767e7194bbd700ec4131de4332bd22fc5d61087b8aba"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.17/bursar_0.1.0-rc.17_darwin_amd64.tar.gz"
      sha256 "6c445cef8e580301a557fad6584458a0810d83e1220b26c90da82c6489918924"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.17/bursar_0.1.0-rc.17_linux_arm64.tar.gz"
      sha256 "20ba134b6e3f47efbe0135eb4e6377647ab5d7c0ac68b2e3dee89e3e3f18478c"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.17/bursar_0.1.0-rc.17_linux_amd64.tar.gz"
      sha256 "89ffc308fc907841098aef45d9fb2781103cf18809962aa56a2cc39fc3062b89"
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
