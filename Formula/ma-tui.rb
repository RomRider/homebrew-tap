class MaTui < Formula
  desc "Music Assistant in your terminal, as a controller and a speaker"
  homepage "https://github.com/RomRider/ma-tui"
  version "2.1.0"
  license "MIT"

  depends_on :linux

  on_intel do
    url "https://github.com/RomRider/ma-tui/releases/download/v2.1.0/ma-tui-v2.1.0-linux-x86_64.tar.gz"
    sha256 "645a29baf06e6a825ec50e6187a02074e2898e9ee52321e71abcd28ef38315b1"
  end

  on_arm do
    url "https://github.com/RomRider/ma-tui/releases/download/v2.1.0/ma-tui-v2.1.0-linux-aarch64.tar.gz"
    sha256 "0c7d56a9ef75406820da3ae5af2e2e72a356bb4c1362021283b343761796c5cb"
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
