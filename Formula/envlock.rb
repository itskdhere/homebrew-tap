class Envlock < Formula
  desc "Zero-cloud, tamper-evident encryption for .env files"
  homepage "https://github.com/itskdhere/envlock"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itskdhere/envlock/releases/download/v0.11.0/envlock_0.11.0_darwin_arm64.tar.gz"
      sha256 "fa4d6e139506369e4c9a762214bea18cd8b21af025e227cb75a9d9bdb892dac2"
    end
    on_intel do
      url "https://github.com/itskdhere/envlock/releases/download/v0.11.0/envlock_0.11.0_darwin_amd64.tar.gz"
      sha256 "dad843fc05fc3837d7f9ce658aea20b68c6766a889663d738d46c5f4a7e659b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itskdhere/envlock/releases/download/v0.11.0/envlock_0.11.0_linux_arm64.tar.gz"
      sha256 "4a3ccf936581ce53edae6d6cd4f688fe11ee47a98b79877148329d74a5a8dc5b"
    end
    on_intel do
      url "https://github.com/itskdhere/envlock/releases/download/v0.11.0/envlock_0.11.0_linux_amd64.tar.gz"
      sha256 "39a4ce5c5446f0b53f754badc97ae87723cda34f48a0f76eef14ac359bf1280e"
    end
  end

  def install
    bin.install "envlock"
    bin.install_symlink "envlock" => "el"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envlock version")
  end
end
