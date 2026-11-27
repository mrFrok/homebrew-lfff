class Lfff < Formula
  desc "Free, open-source firmware flasher for Android A/B devices via fastboot"
  homepage "https://github.com/mrFrok/LibreFastbootFirmwareFlasher"
  version "3.7.2"

  url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-macos-aarch64.tar.gz"
  sha256 "a9941984bd8eb6dda9cd71169a6f1650bfe736af7f6355c80aec75f5ca57c7af"

  resource "cli" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-macos-aarch64.tar.gz"
        sha256 "a9941984bd8eb6dda9cd71169a6f1650bfe736af7f6355c80aec75f5ca57c7af"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-macos-x86_64.tar.gz"
        sha256 "7286d9030252833abc009d0930c024be57f2f2c13d6eabad63e8bbb0902c721a"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-linux-aarch64.tar.gz"
        sha256 "12a1e6f47297703ff5965f08c59bd358e130be090758294cb2b91c0ae09539e4"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-linux-x86_64.tar.gz"
        sha256 "0e89377c7b1665b38a183ac54110bc9fb10334d9ef831529737cce3951d5a1f6"
      end
    end
  end

  resource "gui" do
    on_macos do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-gui-macos-aarch64.tar.gz"
        sha256 "5d0f3cc5199ca8066d5a9d56c4bfd855abe4bfdf0adc5c9e4afb8a4345a7c4a6"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-gui-macos-x86_64.tar.gz"
        sha256 "9fce716f5d3221fd1b7ed285d4e926683111a30ee105c50a5ee0a2b52eeffd97"
      end
    end
    on_linux do
      on_arm do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-gui-linux-aarch64.tar.gz"
        sha256 "899e32817fae473b3414ed71af600d62b3c1ac47ffc7444d4f1d3ebc579e889a"
      end
      on_intel do
        url "https://github.com/mrFrok/LibreFastbootFirmwareFlasher/releases/download/v3.7.2/lfff-gui-linux-x86_64.tar.gz"
        sha256 "143aee05c8f7368336edfef4d84cb5b4c6dd9920f118251a10bbb0c5fbc7a8f5"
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
