class Tapback < Formula
  desc "Terminal iMessage client, on the Mac or over SSH"
  homepage "https://github.com/Davey-Hughes/tapback"
  version "0.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Davey-Hughes/tapback/releases/download/v0.1.0/tapback-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "38620c71039eda0ca16aeb9660d1b39e53e1b5f6894393dc27d019f694e6de65"
    end

    on_intel do
      url "https://github.com/Davey-Hughes/tapback/releases/download/v0.1.0/tapback-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "67225d3efef66a49ba83e9eb4a2321dc77999fde491b612060504ad8c8c5831f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Davey-Hughes/tapback/releases/download/v0.1.0/tapback-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c50fee2a3b5ef8e249b537577937903dab2de03a0df9ac66be08a36d319a12be"
    end

    on_intel do
      url "https://github.com/Davey-Hughes/tapback/releases/download/v0.1.0/tapback-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "16911ab1c1a5a8cc26d2b1c4911e68848c65078b88becd69ba37aee7c02ba16b"
    end
  end

  def install
    bin.install "tapback"
  end

  def caveats
    <<~EOS
      tapback reads and sends iMessages through imsg on a Mac.
      Install imsg on your Mac and grant Full Disk Access before running tapback.
      For SSH mode, configure [ssh].host in ~/.config/tapback/config.toml.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tapback --version")
  end
end
