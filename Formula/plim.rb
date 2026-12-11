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
      url "https://github.com/pglockner/plim/releases/download/v0.4.0/plim-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9b40d4a19c4bbac616050400c0a0cc60bd42e77052b5ebdd86b50b7c4a33236"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.4.0/plim-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "cc7dd77903a4b260c5bcfa562b689d3dcfdb3caad4f9b3e9094113dbb5b3099d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pglockner/plim/releases/download/v0.4.0/plim-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc55489e8703f38442825f7f0f399856ce689212d07317dccbd56842d7438248"
    end
    on_intel do
      url "https://github.com/pglockner/plim/releases/download/v0.4.0/plim-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f84755d0b8c11a12b4aaa6e0504fd42e42ac14431f41164e1cdb737109dc5de5"
    end
  end

  def install
    bin.install "plim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plim --version")
  end
end
