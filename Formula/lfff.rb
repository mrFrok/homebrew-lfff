class Lfff < Formula
  desc "Free, open-source firmware flasher for Android A/B devices via fastboot"
  homepage "https://github.com/mrFrok/LibreFastbootFirmwareFlasher"
  version "3.7.4"

  url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-macos-aarch64.tar.gz"
  sha256 "d8764decc12a61e8876877e9c603f1dcefba42cb240c34ca2bc8399e9d9a3236"

  resource "cli" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-macos-aarch64.tar.gz"
        sha256 "d8764decc12a61e8876877e9c603f1dcefba42cb240c34ca2bc8399e9d9a3236"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-macos-x86_64.tar.gz"
        sha256 "c04f418e24d4622401d002dd27c35449afa8cd5bfb0614be9ff0636f315035fe"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-linux-aarch64.tar.gz"
        sha256 "bf810ae6193aaa7ce879ba0f9f3bc866114389b1f8effdbfb322932d8305d11d"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-linux-x86_64.tar.gz"
        sha256 "c335134b02e4bd5ae113f01871237125be933d0442e3ade3ade1a95db8b7ad4b"
      end
    end
  end

  resource "gui" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-gui-macos-aarch64.tar.gz"
        sha256 "2264c3fd66e370f52b297b417021da64fe01afb00be6e51b18a8ed200df2ad6f"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-gui-macos-x86_64.tar.gz"
        sha256 "5d790162db40b71d37a45d19ac8a95d41e2ca98e1a2c3634c059595110761c19"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-gui-linux-aarch64.tar.gz"
        sha256 "39422a6a33f203cde2e85936638c274158938b623c4602db02397ea7c428b289"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.4/lfff-gui-linux-x86_64.tar.gz"
        sha256 "c1218b1a2f95db998dd7260022329aa920912150321b66f8443fb9788339245f"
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
