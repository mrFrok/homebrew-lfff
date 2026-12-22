class Lfff < Formula
  desc "Free, open-source firmware flasher for Android A/B devices via fastboot"
  homepage "https://github.com/mrFrok/LibreFastbootFirmwareFlasher"
  version "3.7.6"

  url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-macos-aarch64.tar.gz"
  sha256 "4dd66493867f4120dfd80776a5b455be3199fa70be1f1509e2f748d4d13bbc7b"

  resource "cli" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-macos-aarch64.tar.gz"
        sha256 "4dd66493867f4120dfd80776a5b455be3199fa70be1f1509e2f748d4d13bbc7b"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-macos-x86_64.tar.gz"
        sha256 "58af5d35871a78e644081decb08d56afe96c99cd4c7743a431ca1fdad04b0d6f"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-linux-aarch64.tar.gz"
        sha256 "be1b6b218c4012afc0dc9903413c6cd9b217010d75ec77a472afe222c52b9158"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-linux-x86_64.tar.gz"
        sha256 "b730122568f99c7464d70113dde96955f848a2cd2c59710b19acec6bb2f7bb33"
      end
    end
  end

  resource "gui" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-gui-macos-aarch64.tar.gz"
        sha256 "404133729ae6e1814233ff34d7e2ebb9cebf71caeb9fe6891b86ea81b04a691c"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-gui-macos-x86_64.tar.gz"
        sha256 "4d4d2eca943dbd95c64b558b93ca411f9ddff89e5dca468d29565c65675d5fa6"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-gui-linux-aarch64.tar.gz"
        sha256 "b78ad583d8fb18c2e128b5c32a4d0e9101539ce12170c11ab532246598c7a430"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.6/lfff-gui-linux-x86_64.tar.gz"
        sha256 "a2acd29cc033ce7899bc3c85e65b8df6ec51a7c27fe6cccbc530454e0fcb72ca"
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
