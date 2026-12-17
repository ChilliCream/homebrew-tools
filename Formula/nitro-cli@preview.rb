class NitroCli@preview < Formula
  desc "ChilliCream Nitro Command Line"
  homepage "https://chillicream.com"
  version "16.8.3-p.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.3-p.1/nitro-osx-arm64.zip"
      sha256 "60fa0f5de4addf4279b34eed307c7408d5836ba860c8c4e7201895c605572f60"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.3-p.1/nitro-osx-x64.zip"
      sha256 "b3757a84067fd313d72a97685cbb68358574bc54fcfe7bef9dee1a3f9e3ec71c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.3-p.1/nitro-linux-arm64.tar.gz"
      sha256 "3c443afc0a72cf49b50a02b9abba811ff56cc47878eed82064ed12b2e063eea0"
    end
    on_intel do
      url "https://github.com/ChilliCream/graphql-platform/releases/download/16.8.3-p.1/nitro-linux-x64.tar.gz"
      sha256 "07373239ef403a1da3731837b2e485845a43182495474b0c1c0153e819ca0138"
    end
  end

  def install
    bin.install "nitro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nitro --version")
  end
end
