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
      url "https://github.com/pglockner/plim/releases/download/v0.5.2/plim-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "793582fd729597fe9fe25bda452e6e9547b173afa08979d107223022c976decc"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.2/plim-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "beff670fe8f16278c4f1570e847b131083bf9c270493058a68c50f3ceac4a1a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pglockner/plim/releases/download/v0.5.2/plim-v0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9df9928ecc2e56f4b5975019f2b1d8604530c56c1922df5b87d22f700569dce5"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.5.2/plim-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7961cc9037c30b2a08e87b8f915b82282d266fdacea372148ac8f132e7a33874"
    end
  end

  def install
    bin.install "plim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plim --version")
  end
end
