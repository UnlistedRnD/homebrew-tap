class Mcplibrary < Formula
  desc "Test an MCP server before its users or a directory find the problem"
  homepage "https://github.com/UnlistedRnD/mcplibrary-check"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.3/mcplibrary_darwin_arm64.tar.gz"
      sha256 "1ababf98ae7d8ba2cf36828a537342cbba18d122100e35768cebac7965160027"
    end
    on_intel do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.3/mcplibrary_darwin_amd64.tar.gz"
      sha256 "5c7ae50f5e6ff25c060c0df457999fe0ffba0723012611edb1f10f8b8419eac8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.3/mcplibrary_linux_arm64.tar.gz"
      sha256 "af9313804a72e739717bada4759c79a956456c560d5a40a9e4571af5edc2783a"
    end
    on_intel do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.3/mcplibrary_linux_amd64.tar.gz"
      sha256 "019ab5d2a2cd29e5d2a88ae1613e70cff41696cc386511e35b42d6b538e6c33b"
    end
  end

  def install
    bin.install "mcplibrary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcplibrary version")
  end
end
