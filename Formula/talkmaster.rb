class Talkmaster < Formula
  desc "Renderer that turns PODML episode documents into audio and chapters"
  homepage "https://github.com/rmoriz/talkmaster"
  # Upstream rebuilds these assets in place on every green CI run on `main`, so
  # the URL points at the rolling `latest` release instead of a version tag and
  # the checksums track the current build. Refresh both with
  # `curl -sfLO <url>` plus `shasum -a 256` when they drift.
  #
  # There are no Linux URLs on purpose: those binaries need glibc 2.41
  # (Ubuntu 26.04), which is newer than Homebrew's Linux baseline.
  url "https://github.com/rmoriz/talkmaster/releases/download/latest/talkmaster-macos-aarch64.tar.gz"
  version "0.1.0"
  sha256 "b75539ccb93fdfea6b89767f9cfd8ac13aef379fa2bd4be48f57e8e1d2ffa62b"
  license "GPL-3.0-or-later"

  livecheck do
    skip "upstream publishes only a rolling `latest` release"
  end

  depends_on "ffmpeg"
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/rmoriz/talkmaster/releases/download/latest/talkmaster-macos-x86_64.tar.gz"
      sha256 "c774a108a93d30d2a1b5a7668915564899d6ca6ce2e76999d6714a222dc02c1a"
    end
  end

  def install
    bin.install "talkmaster"
  end

  def caveats
    <<~EOS
      These are upstream's prebuilt, unsigned macOS binaries of `main`, and the
      formula's checksums pin the build that was current when it was written.
      If a download fails with a checksum mismatch, upstream has rebuilt the
      assets in place.

      Rendering needs credentials for the speech provider named in the PODML
      document, and a system font (or TALKMASTER_CARD_FONT) for card covers.
      ffmpeg and ffprobe are installed as a dependency.
    EOS
  end

  test do
    assert_match "talkmaster #{version}", shell_output("#{bin}/talkmaster --version")
  end
end
