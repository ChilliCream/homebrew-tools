class NitroCli@preview < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.8.0-p.30"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.30/nitro-osx-arm64.zip"
      sha256 "bd69566e084d8f68ca878d3ffe86dc14eac845169a1a2170146ad28cfc4c4718"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.30/nitro-osx-x64.zip"
      sha256 "42045e5f4c58c57a8d0d0880a1b956a481edfc8c90208b93c33d5e0e0aa9eeab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.30/nitro-linux-arm64.tar.gz"
      sha256 "64f6d57d4eefb6d3ba0df7086625df360140fbbe7eadec3d0a2d21c3777805b0"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.30/nitro-linux-x64.tar.gz"
      sha256 "901e78e5345fd640ed4e867573241e7ec62ea29b98c20ccefa9046e425966abf"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
