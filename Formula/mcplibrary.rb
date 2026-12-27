class Mcplibrary < Formula
  desc "Test an MCP server before its users or a directory find the problem"
  homepage "https://github.com/UnlistedRnD/mcplibrary-check"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.1/mcplibrary_darwin_arm64.tar.gz"
      sha256 "d2716f57a3dd6ab779b4b5b100d914d1787c5b33831d2e2f6f27bf9f2cde24f4"
    end
    on_intel do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.1/mcplibrary_darwin_amd64.tar.gz"
      sha256 "92dd4e9e1cc4a837a9e24d5ca909d2a7f6305dd1ecdf00cfd3f5f71cbb86fa4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.1/mcplibrary_linux_arm64.tar.gz"
      sha256 "7e265fa29b447b48731e11578189a7239e2748fc14bd3582c5446eca1e75b924"
    end
    on_intel do
      url "https://github.com/UnlistedRnD/mcplibrary-check/releases/download/v1.0.1/mcplibrary_linux_amd64.tar.gz"
      sha256 "64e58593654e91c8832fbae3e29432276ff8b582f7a9b9e48f924ca6ded9184b"
    end
  end

  def install
    bin.install "mcplibrary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcplibrary version")
  end
end
