# Installs the prebuilt hclaro release archive for macOS and Linux (arm64 and amd64).
# Update and test steps: https://github.com/botopsy/hclaro/blob/master/docs/RELEASING.md#homebrew-formula
# For each release, update the version in the four urls and their sha256 values from hclaro_<version>_checksums.txt.
class Hclaro < Formula
  desc "Local-first manager for Terraform and OpenTofu projects"
  homepage "https://github.com/botopsy/hclaro"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/botopsy/hclaro/releases/download/v2.0.1/hclaro_2.0.1_darwin_arm64.tar.gz"
      sha256 "31b5e8de0c62d2a034cc418c079af0204667278b96d8c7b641fdbc8a6fd4cb3d"
    end
    on_intel do
      url "https://github.com/botopsy/hclaro/releases/download/v2.0.1/hclaro_2.0.1_darwin_amd64.tar.gz"
      sha256 "909ca7b5f87623504e70d0d917cea5092faddf55f5308d17bc3b15e4dafa8863"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/botopsy/hclaro/releases/download/v2.0.1/hclaro_2.0.1_linux_arm64.tar.gz"
      sha256 "873b1c56134b5c66d9ee5e7773e910a18ad982e0e0116ac50e82aa6997435f5f"
    end
    on_intel do
      url "https://github.com/botopsy/hclaro/releases/download/v2.0.1/hclaro_2.0.1_linux_amd64.tar.gz"
      sha256 "52fb020b9768554a65738fa40ce9c71cad73158a4e1b67fca967b0a650534cbc"
    end
  end

  def install
    bin.install "hclaro"
    prefix.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_equal "hclaro #{version}", shell_output("#{bin}/hclaro --version").strip
  end
end
