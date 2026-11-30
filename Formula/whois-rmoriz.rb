class WhoisRmoriz < Formula
  desc "WHOIS and RDAP client, a behaviour-compatible port of Debian whois"
  homepage "https://github.com/rmoriz/whois"
  license "GPL-2.0-or-later"

  # Upstream also keeps a rolling "latest" release whose tag is not a version;
  # the strategy scans the tagged releases and the regex ignores it.
  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/rmoriz/whois/releases/download/v0.3.0/whois-aarch64-apple-darwin.tar.gz"
      sha256 "cfb4e78a93763d8ffa1a48babaaa8fd50094931350f6f36432e55d08798a8a81"
    end

    on_intel do
      url "https://github.com/rmoriz/whois/releases/download/v0.3.0/whois-x86_64-apple-darwin.tar.gz"
      sha256 "1266ced31d1361d60aca2bb1e8a3964c14e5c1f38741c319d5d99ac6af36e7bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmoriz/whois/releases/download/v0.3.0/whois-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17d72107e8b86d10ddb86bd7d85e121d95e5ba7f16699e4f23e111fd2eb0746a"
    end

    on_intel do
      url "https://github.com/rmoriz/whois/releases/download/v0.3.0/whois-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bdf1c7cf9ab2ec5fcf4b4ed9fac67cf5ffcfb649e28924ab5269a4adcda6e6c1"
    end
  end

  # The release tarballs still only carry the bash completions, so all three
  # shells are taken from the packaging directory at a pinned commit. Drop this
  # resource once the release job packages debian/*-completion.
  resource "completions" do
    url "https://github.com/rmoriz/whois/archive/54077f476fa52befa31edf2e5ec7c5dec10c2062.tar.gz"
    sha256 "e3da28eb517f6014bba769ad12036f01ef522a98d6a39d2e800372e37d66d933"
  end

  def install
    # Both commands need to be renamed: `whois` belongs to macOS (and to the
    # keg-only homebrew/core formula), `mkpasswd` to the `expect` formula.
    bin.install "whois" => "whois-rmoriz"
    bin.install "mkpasswd" => "mkpasswd-rmoriz"

    man1.install "man/whois.1" => "whois-rmoriz.1"
    man1.install "man/mkpasswd.1" => "mkpasswd-rmoriz.1"
    man5.install "man/whois.conf.5"

    # Completions ship in Debian's packaging directory and already use the
    # prefixed command names.
    resource("completions").stage do
      bash_completion.install "debian/bash-completion/whois-rmoriz"
      bash_completion.install "debian/bash-completion/mkpasswd-rmoriz"
      zsh_completion.install "debian/zsh-completion/_whois-rmoriz"
      zsh_completion.install "debian/zsh-completion/_mkpasswd-rmoriz"
      fish_completion.install "debian/fish-completion/whois-rmoriz.fish"
      fish_completion.install "debian/fish-completion/mkpasswd-rmoriz.fish"
    end
  end

  def caveats
    <<~EOS
      The commands are installed as `whois-rmoriz` and `mkpasswd-rmoriz` so they
      do not shadow /usr/bin/whois or the `mkpasswd` shipped with `expect`.

      These are upstream's prebuilt binaries, so they use upstream's build
      defaults: the client reads /etc/whois.conf and mkpasswd has no libxcrypt
      methods (yescrypt, scrypt, sm3, nt).
    EOS
  end

  test do
    assert_match "whois/rmoriz #{version}", shell_output("#{bin}/whois-rmoriz --version")
    assert_match "mkpasswd/rmoriz #{version}", shell_output("#{bin}/mkpasswd-rmoriz --version")

    assert_path_exists man1/"whois-rmoriz.1"
    assert_path_exists man1/"mkpasswd-rmoriz.1"
    assert_path_exists man5/"whois.conf.5"
    assert_path_exists zsh_completion/"_whois-rmoriz"
    assert_path_exists zsh_completion/"_mkpasswd-rmoriz"
    assert_path_exists fish_completion/"whois-rmoriz.fish"
    assert_path_exists fish_completion/"mkpasswd-rmoriz.fish"

    # A fixed salt makes the output deterministic and proves that crypt(3) works
    # in the prebuilt binary.
    assert_equal "$6$saltsalt$qFmFH.bQmmtXzyBY0s9v7Oicd2z4XSIecDzlB5KiA2/jctKu9YterLp8wwnSq.qc.eoxqOmSuNp2xS0ktL3nh/",
                 shell_output("#{bin}/mkpasswd-rmoriz -m sha-512 -S saltsalt password").strip
  end
end
