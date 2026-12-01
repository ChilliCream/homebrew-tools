class NitroCli@preview < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.8.0-p.29"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.29/nitro-osx-arm64.zip"
      sha256 "2e7e13dc23c6b0b7995a65959a6eb18551b75b410cc94b17d9650a30dcc9b7c4"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.29/nitro-osx-x64.zip"
      sha256 "f5688129e84d52af010808d39be1709b034379702308bba0e3daa6bad5260135"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.29/nitro-linux-arm64.tar.gz"
      sha256 "41dcf6ac9c9c169ce77694e73f7ee6a88b0f2ea3ce9dbaeaf4ba044391f8f6c4"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.29/nitro-linux-x64.tar.gz"
      sha256 "ba4cb89384da8292b38e828c5220153d37900c8d70ba16a4dcf997b4396cc546"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
