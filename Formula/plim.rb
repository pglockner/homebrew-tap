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
      url "https://github.com/pglockner/plim/releases/download/v0.5.4/plim-v0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "9f60fd42f7b85c1dd31c712f970b5e85c0a8f1dca720513d08ffcd97a0d4171d"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.4/plim-v0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "1d225975ec384a6356dadf210ef96a88f3afd9498c5088e94a34f92ea8fb5ece"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pglockner/plim/releases/download/v0.5.4/plim-v0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "128b95f7c1b7635d9ab6e55e18dbe4de42d9a81885250c46b6ae80b2ec164a93"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.4/plim-v0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba843057e08ce474ce48ab8a13a52ffac293456cefa909801b7a9628f8428b68"
    end
  end

  def install
    bin.install "plim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plim --version")
  end
end
