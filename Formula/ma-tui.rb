class MaTui < Formula
  desc "Music Assistant in your terminal, as a controller and a speaker"
  homepage "https://github.com/RomRider/ma-tui"
  version "2.2.0"
  license "MIT"

  depends_on :linux

  on_intel do
    url "https://github.com/RomRider/ma-tui/releases/download/v2.2.0/ma-tui-v2.2.0-linux-x86_64.tar.gz"
    sha256 "30cd60c901bf892cd073d783dfe9a6f5cacbe0c4ae721455aee3e29617dfa0c6"
  end

  on_arm do
    url "https://github.com/RomRider/ma-tui/releases/download/v2.2.0/ma-tui-v2.2.0-linux-aarch64.tar.gz"
    sha256 "815980f05b40d47edf397cfe32fca713be9e8d5c4285c327efdc78af9dd0d1be"
  end

  def install
    bin.install "ma-tui"
    share.install "third-party" => "ma-tui-licenses"
    (share/"applications").install "ma-tui.desktop"
    (share/"icons/hicolor/scalable/apps").install "ma-tui.svg"
  end

  def caveats
    <<~EOS
      MA-TUI uses the ALSA library of your system (libasound.so.2), so that sound
      goes where your desktop sends it. To keep your login it needs secret-tool:
      libsecret-tools on Debian and Ubuntu, libsecret elsewhere.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ma-tui --version")
  end
end
