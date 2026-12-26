class MaTui < Formula
  desc "Music Assistant in your terminal, as a controller and a speaker"
  homepage "https://github.com/RomRider/ma-tui"
  url "https://github.com/RomRider/ma-tui/releases/download/v2.0.0/ma-tui-v2.0.0-linux-x86_64.tar.gz"
  sha256 "ac63ff859bf88ca6f62546a97fa45a3a4e4d44a1c9de01f835ed3ac62adb543e"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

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
