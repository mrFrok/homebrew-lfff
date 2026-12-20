class Lfff < Formula
  desc "Free, open-source firmware flasher for Android A/B devices via fastboot"
  homepage "https://github.com/mrFrok/LibreFastbootFirmwareFlasher"
  version "3.7.5"

  url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-macos-aarch64.tar.gz"
  sha256 "bdff34ffb0176d9bac510f3ead6a9c978b2770abe433888947bcfe1833fce11c"

  resource "cli" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-macos-aarch64.tar.gz"
        sha256 "bdff34ffb0176d9bac510f3ead6a9c978b2770abe433888947bcfe1833fce11c"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-macos-x86_64.tar.gz"
        sha256 "e9924de14dd5e50ad7c4ed63e11e19edea30b4ab3fb3b2606f5995e03566c6b4"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-linux-aarch64.tar.gz"
        sha256 "80129ee95cbc2087bfff5794fe884e29565db5b2ffedb79c93621d68acbb4d2b"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-linux-x86_64.tar.gz"
        sha256 "631ebcb65f442873af18a51f1afa4ec557894b46d3f916830586f42f681338d8"
      end
    end
  end

  resource "gui" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-gui-macos-aarch64.tar.gz"
        sha256 "31acb49c26477789571223db90a8fa6cc03cb8eebd7b601026d4a3c0a502ebac"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-gui-macos-x86_64.tar.gz"
        sha256 "90cefb8954b0318cf198ffb71dbd9e43ca6eee5e1563cf9a94bd2c36ffe72368"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-gui-linux-aarch64.tar.gz"
        sha256 "1e901b9883af843df368afe8a8b79ba0539c3217424446c924848b39ed5d9abf"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.5/lfff-gui-linux-x86_64.tar.gz"
        sha256 "74c24eb39fd7b78cddcf4fbd539ced162e16b6d888863d6f0c326574567eec23"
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
