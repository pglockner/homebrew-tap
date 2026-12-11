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
      url "https://github.com/pglockner/plim/releases/download/v0.5.0/plim-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "e5276924fc44d43f0b6ee4a6415d2a59ad1bdb9079a468547b67f0565ac12a1c"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.0/plim-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "c62e107f729d37414625f91eb3f79035fbedbeb5e3af83051744c4de3a43d99c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pglockner/plim/releases/download/v0.5.0/plim-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4bb45e0c42066fcfabd7e7e79e77aef2cae823f3c980282002c300201dd2e77f"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.0/plim-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98f5fa7c5eaa046ee38690ceeb46d6fcb52e1a3a64f179a65e29d171a727e1d6"
    end
  end

  def install
    bin.install "plim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plim --version")
  end
end
