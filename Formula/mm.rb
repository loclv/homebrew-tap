class Mm < Formula
  desc "Generate a Conventional Commit message from Git changes and commit it"
  homepage "https://github.com/loclv/mm"
  version "0.2.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.13/mm-aarch64-apple-darwin.tar.gz"
      sha256 "00eb1b22949b9db644af7590e89c7d2744aec685a1a1edea346459cb1503b32f"
    end
    on_intel do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.13/mm-x86_64-apple-darwin.tar.gz"
      sha256 "79acbbd5da53f2b6c9b7ce8599cb8482ced91ade6b57d1205b2d68362fb42a4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.13/mm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d663cb6264cf8beccd3b433dc1f6746070dedbbb4a7953674b559cfd595e9e4"
    end
    on_intel do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.13/mm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea9dedd84e74d6d9b2a64013fc7524ea954fb8c25b841b09cf386086c9096422"
    end
  end

  def install
    bin.install "mm"
  end

  test do
    assert_match "mm - commit with an automatically generated message", shell_output("#{bin}/mm --help")
  end
end
