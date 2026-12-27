class Envlock < Formula
  desc "Zero-cloud, tamper-evident encryption for .env files"
  homepage "https://github.com/itskdhere/envlock"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itskdhere/envlock/releases/download/v0.12.0/envlock_0.12.0_darwin_arm64.tar.gz"
      sha256 "be91c25544d3ac205ca6f54de6a81513a3ac53e58a14ad2bd56906c973b3c5b7"
    end
    on_intel do
      url "https://github.com/itskdhere/envlock/releases/download/v0.12.0/envlock_0.12.0_darwin_amd64.tar.gz"
      sha256 "6a3dd4d173145dca025afdd06e52bc4459a4696177080115c5b21ae07a04439a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itskdhere/envlock/releases/download/v0.12.0/envlock_0.12.0_linux_arm64.tar.gz"
      sha256 "09332255c186dad176e0fdecaed7e48578fb64ae90a3adce27b42f779a2a7e96"
    end
    on_intel do
      url "https://github.com/itskdhere/envlock/releases/download/v0.12.0/envlock_0.12.0_linux_amd64.tar.gz"
      sha256 "676334ba4a5e73f1f397578efe6e6379cb098f292696d93a19af155c50ace425"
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
