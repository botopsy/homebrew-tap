# Installs the prebuilt hclaro release archive for macOS and Linux (arm64 and amd64).
# Update and test steps: https://github.com/botopsy/hclaro/blob/master/docs/RELEASING.md#homebrew-formula
# For each release, update the version in the four urls and their sha256 values from hclaro_<version>_checksums.txt.
class Hclaro < Formula
  desc "Local-first manager for Terraform and OpenTofu projects"
  homepage "https://github.com/botopsy/hclaro"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/botopsy/hclaro/releases/download/v1.1.0/hclaro_1.1.0_darwin_arm64.tar.gz"
      sha256 "6531929126ecb9adb80e58f9f6e3d9363cd0b642db8efad12fc64e8298b97411"
    end
    on_intel do
      url "https://github.com/botopsy/hclaro/releases/download/v1.1.0/hclaro_1.1.0_darwin_amd64.tar.gz"
      sha256 "0645d4782b3fa18679dc90be1dc4d26ba9d24c7b1a9443351519570db91c1843"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/botopsy/hclaro/releases/download/v1.1.0/hclaro_1.1.0_linux_arm64.tar.gz"
      sha256 "c1baf6dd6044ad840434bb7dcc354622ffd429a59263b29b6e1f69092d816bf0"
    end
    on_intel do
      url "https://github.com/botopsy/hclaro/releases/download/v1.1.0/hclaro_1.1.0_linux_amd64.tar.gz"
      sha256 "d6bf5f5f314b879a0fb8418e61d712d19abd482ed6eb637bcbf0c5cd4bf7c8aa"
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
