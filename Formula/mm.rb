class Mm < Formula
  desc "Generate a Conventional Commit message from Git changes and commit it"
  homepage "https://github.com/loclv/mm"
  version "0.2.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.16/mm-aarch64-apple-darwin.tar.gz"
      sha256 "8728d14426812d4b73cd162055584e134f4f0990df25b6ab645f2daf9d6d43e6"
    end
    on_intel do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.16/mm-x86_64-apple-darwin.tar.gz"
      sha256 "1efef8f691d784fc8bca2b52105ec6b433ebdd882abd6b4683c9aed02a198632"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.16/mm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea689733f738a73ada791e0cf1221612b25c93e1bb8aa56255be1cca16a6c3d2"
    end
    on_intel do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.16/mm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e27b876c0b036d52d48f841e7fd467d8c0014b0c58cbfc840b565426217a4fef"
    end
  end

  def install
    bin.install "mm"
  end

  test do
    assert_match "mm - commit with an automatically generated message", shell_output("#{bin}/mm --help")
  end
end
