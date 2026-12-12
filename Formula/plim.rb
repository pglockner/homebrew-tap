class Plim < Formula
  desc "Minimal, single-purpose command-line audio player"
  homepage "https://github.com/pglockner/plim"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/pglockner/plim/releases/download/v0.5.1/plim-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "849f821ef6a5a6ed071066ed4180c69989b9fb79443df5897a5663fb481f55fb"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.1/plim-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "5943d116d7968abda43be6cf8c8d7b25bc66e779ff63e537317ff45b413fc7a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pglockner/plim/releases/download/v0.5.1/plim-v0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e825378a7cfc90b4eae034ee8aeb40a9ec3706d7ed686024c7d4ffeca0175e67"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.1/plim-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7820e0a61a6f3d98cd8d2829484b7287dc4b8152843b5cd18e2281995372a421"
    end
  end

  def install
    bin.install "plim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plim --version")
  end
end
