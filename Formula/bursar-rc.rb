# Written by the CLI's release workflow for cli/v0.1.0-rc.33. Do not edit it by hand.
class BursarRc < Formula
  desc "Remote CLI for the Bursar admin API"
  homepage "https://github.com/technobros-dev/bursar"
  version "0.1.0-rc.33"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.33/bursar_0.1.0-rc.33_darwin_arm64.tar.gz"
      sha256 "a9195b6cb8e8f1e952ee35318e2f092a0375eaaeb767b8aa78e85cf2fb922816"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.33/bursar_0.1.0-rc.33_darwin_amd64.tar.gz"
      sha256 "b4d50b7f7eb5a64f1fd043b35fb6cb8091e56819b0b3bc6bb51b527d43476b81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.33/bursar_0.1.0-rc.33_linux_arm64.tar.gz"
      sha256 "8ceac1a70a9f76bb7df0ef8085e2aded5b9506b5586dc2fb7a164570409080e3"
    end
    on_intel do
      url "https://github.com/technobros-dev/homebrew-tap/releases/download/cli/v0.1.0-rc.33/bursar_0.1.0-rc.33_linux_amd64.tar.gz"
      sha256 "9a3222b40c7713122013b0633fe20a9946dd5d5c4e455455e2b8868ace711ae4"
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
