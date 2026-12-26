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
      url "https://github.com/pglockner/plim/releases/download/v0.5.3/plim-v0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "17d8642619a8fe88963508853b70fe720be64998d9779fe87bc35d57d46855e3"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.3/plim-v0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "e28fbfc82d5fcc4ec5572c753dafcfb074326eee9b5ab1e6d080bdabee5d07b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pglockner/plim/releases/download/v0.5.3/plim-v0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe5c9d8ef5c9abebc73af3b41e3b213e4a31c31b621240a08e5af6636639854a"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.3/plim-v0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e92bcbfd4e99d2520ab67222fd723cd4b36b5ff878898eb04ac30bd56b7c5bf0"
    end
  end

  def install
    bin.install "plim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plim --version")
  end
end
