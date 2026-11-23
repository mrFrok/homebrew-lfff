class Lfff < Formula
  desc "Free, open-source firmware flasher for Android A/B devices via fastboot"
  homepage "https://github.com/mrFrok/LibreFastbootFirmwareFlasher"
  version "3.7.1"

  url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-macos-aarch64.tar.gz"
  sha256 "4af37f0947b0f23a0b48fc29891433dd02dbb36735d434084ef3198432d51a25"

  resource "cli" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-macos-aarch64.tar.gz"
        sha256 "4af37f0947b0f23a0b48fc29891433dd02dbb36735d434084ef3198432d51a25"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-macos-x86_64.tar.gz"
        sha256 "fd6363615ba75fc0a6c57b5b302e97cc33d31b19e8bbec675f765bd8c7a2e890"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-linux-aarch64.tar.gz"
        sha256 "e51ed604e34b31eb16d1445ae3be8a158f3348a6fa0aac8c7f1182553c4bed3e"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-linux-x86_64.tar.gz"
        sha256 "0fdb9b5fc235145b01af1c0d430aaf2ea393373f9f050eedde1df1740129e2b3"
      end
    end
  end

  resource "gui" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-gui-macos-aarch64.tar.gz"
        sha256 "96e9d5e895412ea1b4a1f20e98a909f0def992186cfb9eff2a183855fcc38187"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-gui-macos-x86_64.tar.gz"
        sha256 "c93591c5b519ca97fc78973aad681b827c6560e62e13b5538c08cb561ffb2475"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-gui-linux-aarch64.tar.gz"
        sha256 "40f18ed77b7a2bfc22066a16936faa0b7bb52bbb2a80ab53196bba32b793a33b"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.1/lfff-gui-linux-x86_64.tar.gz"
        sha256 "a34c7cf03a2ad2a6a4462b1bcbb4e5e3b03bafa5366f1b7e9d41a13331966aef"
      end
    end
  end

  def install
    resource("cli").stage { bin.install "lfff" }
    # On macOS the app comes from the cask, which also pulls in this formula:
    # installing it here too would clash over bin/lfff-gui.
    unless OS.mac?
      resource("gui").stage { bin.install "lfff-gui" }
    end

    generate_completions_from_executable(bin/"lfff", "completion")
  end

  def caveats
    if OS.mac?
      <<~EOS
        This formula is the command-line tool. For the app:
          brew install --cask librefastbootfirmwareflasher
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lfff --version")
    assert_predicate bin/"lfff-gui", :exist? unless OS.mac?
  end
end
