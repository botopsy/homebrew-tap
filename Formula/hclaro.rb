# Installs the prebuilt hclaro release archive for macOS and Linux (arm64 and amd64).
# Update and test steps: https://github.com/botopsy/hclaro/blob/master/docs/RELEASING.md#homebrew-formula
# For each release, update the version in the four urls and their sha256 values from hclaro_<version>_checksums.txt.
class Hclaro < Formula
  desc "Local-first manager for Terraform and OpenTofu projects"
  homepage "https://github.com/botopsy/hclaro"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/botopsy/hclaro/releases/download/v1.1.1/hclaro_1.1.1_darwin_arm64.tar.gz"
      sha256 "1b4dd767d739b045e7cdb819c7138b4c7d9d40d30880eb2463d62fff275a5078"
    end
    on_intel do
      url "https://github.com/botopsy/hclaro/releases/download/v1.1.1/hclaro_1.1.1_darwin_amd64.tar.gz"
      sha256 "3a6a0bd05b15e8494e9bed83370f4789ca914b116ddb2e871f14255882ca9399"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/botopsy/hclaro/releases/download/v1.1.1/hclaro_1.1.1_linux_arm64.tar.gz"
      sha256 "2c677ab3064bebec1da941d49b47f0ab8bbadf66bcd6aa830f20900c6346a91e"
    end
    on_intel do
      url "https://github.com/botopsy/hclaro/releases/download/v1.1.1/hclaro_1.1.1_linux_amd64.tar.gz"
      sha256 "03cf10ba6f9a9d8794bf465c6575904f0980c61d469bb5ed74cc8656c4432750"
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
