class NitroCli@preview < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.8.0-p.31"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.31/nitro-osx-arm64.zip"
      sha256 "589218249f62aab09ffa2730abe6fc92dc30dcbb95bbd23dc5be7ec53e0bf395"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.31/nitro-osx-x64.zip"
      sha256 "8750bc1878eab09f81297406fad55a8abb6bbf2a510cedb68ead8a05cf4a42fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.31/nitro-linux-arm64.tar.gz"
      sha256 "b7098d93ecde7fb609d10ae128a568f1e3931fa97712e31552b2b267cb22a586"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.0-p.31/nitro-linux-x64.tar.gz"
      sha256 "9085f190b0d80af7877e758440879d32f3c2ad0e72b7b8b01304b0c62a19d49d"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
