class NitroCliAT16 < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.8.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_releases
    regex(/^(16\.\d+\.\d+)$/)
  end

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0/nitro-osx-arm64.zip"
      sha256 "aea43d3689ede9064154c0ac742640a7d386197d4f50b954f717c7426e8a8ca0"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0/nitro-osx-x64.zip"
      sha256 "bfbab55fd576536df68c7758ba34b37ff59e43f6de011ef2751ce0f135dfe8e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0/nitro-linux-arm64.tar.gz"
      sha256 "dfb836925e4b0bf925ecc3c5814ad344b4aab7dbf7fd7c8d32c1fb5a9fc3d73e"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0/nitro-linux-x64.tar.gz"
      sha256 "8efff235a204795be49460691a2ec913cea2a7bfe317b2f792b9f2e0141c8189"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
