class Lfff < Formula
  desc "Free, open-source firmware flasher for Android A/B devices via fastboot"
  homepage "https://github.com/mrFrok/LibreFastbootFirmwareFlasher"
  version "3.7.3"

  url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-macos-aarch64.tar.gz"
  sha256 "9ad121f9bb2b8397543e8b83500f7f2e804fd39cf88867e62620653da209ab99"

  resource "cli" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-macos-aarch64.tar.gz"
        sha256 "9ad121f9bb2b8397543e8b83500f7f2e804fd39cf88867e62620653da209ab99"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-macos-x86_64.tar.gz"
        sha256 "ff8cb9e2d8a47f7e3876c7c76882c5b6d7fe528e7641b5e42b310427846b8a29"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-linux-aarch64.tar.gz"
        sha256 "c66c97f1228373c0df378606d4514afc865f3c663a40520d2e81c61813d409e1"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-linux-x86_64.tar.gz"
        sha256 "621aad2ee6c1b377c554363475b004dd05c97f11c6d19a27a4c72609e3de8d5f"
      end
    end
  end

  resource "gui" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-gui-macos-aarch64.tar.gz"
        sha256 "2e80ca1b4f16cf4ead273ccfe4f7f65e50b3e4004fcb37ac1dd2faa39dedf0f3"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-gui-macos-x86_64.tar.gz"
        sha256 "3c0ad2bcd0664bf91c9f4ab9431a04f892ce66f562b9ada9bdbd4ce5e6182e5a"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-gui-linux-aarch64.tar.gz"
        sha256 "480596c02216076f429042358a0d60de603aeefec5069f26834acfc3d6f257e6"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.3/lfff-gui-linux-x86_64.tar.gz"
        sha256 "13ddee938f2008efd37450720fa18f934353647f17196581c53c9646c7c38624"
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
