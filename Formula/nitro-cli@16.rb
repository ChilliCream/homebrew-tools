class NitroCliAT16 < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.8.3"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_releases
    regex(/^(16\.\d+\.\d+)$/)
  end

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.3/nitro-osx-arm64.zip"
      sha256 "e1e09c054eba3cff9148b152a7f684473c1d374355a94e9f8471d4f5e87b97cd"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.3/nitro-osx-x64.zip"
      sha256 "29c9ba2d39dc65e236d6121171755b6c5c3d002a984856f2bc7fbca4133e4247"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.3/nitro-linux-arm64.tar.gz"
      sha256 "36d5793be721102577b3fb2a3e852d71a2104b2a69b1e02997195f1150352129"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.3/nitro-linux-x64.tar.gz"
      sha256 "9596d0b9cc92d5ca37821f7d80c7e0eeaa0f5b5924c934d08a51b7e65af9052e"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
