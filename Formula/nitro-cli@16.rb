class NitroCliAT16 < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.7.8"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_releases
    regex(/^(16\.\d+\.\d+)$/)
  end

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.7.8/nitro-osx-arm64.zip"
      sha256 "138035cf4e816a54cddcf302001f563f110c3b1c0a83cde7971d74d91a16f0da"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.7.8/nitro-osx-x64.zip"
      sha256 "f8cbce21a28bbcfb050a0c78017376e1d66e5b054054425760041aef19fddde0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.7.8/nitro-linux-arm64.tar.gz"
      sha256 "54c8859965febb8b07c1df22ba25f17f061b02c90e4b2e3879baacfc9b2ac07b"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.7.8/nitro-linux-x64.tar.gz"
      sha256 "0ce8bd8923eab9da5b8c12b8b1ec9e33380627478c847ef70bbe3bda36b3d49e"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
