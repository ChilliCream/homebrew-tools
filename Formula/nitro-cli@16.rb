class NitroCliAT16 < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.8.2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_releases
    regex(/^(16\.\d+\.\d+)$/)
  end

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.2/nitro-osx-arm64.zip"
      sha256 "8a89a69c3666e77b792ee7c3bd7c8cf83a2e1489ed85a76674dd53dddaf65520"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.2/nitro-osx-x64.zip"
      sha256 "8cecd89b9170dbd3d7cd8f5e566470640fd18586a9b218f8afdb8b5abbc6d01b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.2/nitro-linux-arm64.tar.gz"
      sha256 "14d4f6408d6d3ae50699835f96a1cc8a99474339a546fcdff01f3c43c74854ca"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.2/nitro-linux-x64.tar.gz"
      sha256 "f37d27974fcd4e7efafc66f8110f6ff2e26aa723cf3d655047a91ab4475a2575"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
