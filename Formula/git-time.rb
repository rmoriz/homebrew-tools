class GitTime < Formula
  desc "Verifiable RFC 3161 timestamps inside git commits"
  homepage "https://github.com/rmoriz/git-time"
  url "https://github.com/rmoriz/git-time/releases/download/v0.4.0/git-time-aarch64-apple-darwin", using: :nounzip
  sha256 "e6d525dcb6a057e263c6d9ca980eec5b772fb8ba45a4077fb63c72d7bc6117a0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/rmoriz/git-time/releases/download/v0.4.0/git-time-aarch64-apple-darwin", using: :nounzip
      sha256 "e6d525dcb6a057e263c6d9ca980eec5b772fb8ba45a4077fb63c72d7bc6117a0"
    end

    on_intel do
      url "https://github.com/rmoriz/git-time/releases/download/v0.4.0/git-time-x86_64-apple-darwin", using: :nounzip
      sha256 "9af52d45972edce13c2cae7782878bc04f5dd7c46ff11e9cc43734824d85e55b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmoriz/git-time/releases/download/v0.4.0/git-time-aarch64-unknown-linux-musl", using: :nounzip
      sha256 "2d951c70f622109bb4d3ae4cb61f2fe478a967e6a93e622d475db046b68274e7"
    end

    on_intel do
      url "https://github.com/rmoriz/git-time/releases/download/v0.4.0/git-time-x86_64-unknown-linux-musl", using: :nounzip
      sha256 "0bf04978622ee4789d7a930bece0a46415a032746f4c31630617e96b0fa9eccd"
    end
  end

  resource "manpage" do
    url "https://raw.githubusercontent.com/rmoriz/git-time/v0.4.0/docs/git-time.1"
    sha256 "0457819ec415bba4a5e2754c7c86349aec95e561d1546c5ab1a79e2106c9c122"
  end

  def install
    bin.install Dir["git-time-*"].first => "git-time"

    resource("manpage").stage do
      man1.install "git-time.1"
    end
  end

  test do
    assert_match "git time #{version}", shell_output("#{bin}/git-time --version")
    assert_path_exists man1/"git-time.1"
  end
end
