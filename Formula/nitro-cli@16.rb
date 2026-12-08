class NitroCliAT16 < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.8.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_releases
    regex(/^(16\.\d+\.\d+)$/)
  end

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.1/nitro-osx-arm64.zip"
      sha256 "7f83775378593a33975726c48f5be27b08d710fd5ffd02265578e138ab5b38b3"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.1/nitro-osx-x64.zip"
      sha256 "1083813f7c253be0b80e9c486ab9d77e46c522a4c7ce4b6da4f0882796927c92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.1/nitro-linux-arm64.tar.gz"
      sha256 "ed6b6cdaf0cc4a97cc653feb1c65ab480b09b1763fc3c17696f2fc56250293e8"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.1/nitro-linux-x64.tar.gz"
      sha256 "560a08d83dea9ab09bd135c63999b528e0b8cda247eb825ca6f58417e4faaae4"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
