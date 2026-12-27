class Mcplibrary < Formula
  desc "Test an MCP server before its users or a directory find the problem"
  homepage "https://github.com/UnlistedRnD/mcplibrary-check"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.2/mcplibrary_darwin_arm64.tar.gz"
      sha256 "e791e566328dfb45ebbc6bc916b03a6b50274dfb024dc2f8f9a551ac6dc72682"
    end
    on_intel do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.2/mcplibrary_darwin_amd64.tar.gz"
      sha256 "dfc6d8039ef99baeaaff63e24f01aa4d33070df76e862256787e1c96f51d38a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.2/mcplibrary_linux_arm64.tar.gz"
      sha256 "40ea0c13f3916cd87510ecc09de3e9b8964b918f300fdee5e8830233c89812a1"
    end
    on_intel do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.2/mcplibrary_linux_amd64.tar.gz"
      sha256 "9689b5db184850527a915f7d525e0801182836c7c5b6534f2a15374f303c777b"
    end
  end

  def install
    bin.install "mcplibrary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcplibrary version")
  end
end
