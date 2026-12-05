class Mm < Formula
  desc "Generate a Conventional Commit message from Git changes and commit it"
  homepage "https://github.com/loclv/mm"
  version "0.2.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.12/mm-aarch64-apple-darwin.tar.gz"
      sha256 "474c7d4ff85275f7c470aceec35156ebd33a09c24fdfe79ea25c7230f39f36dd"
    end
    on_intel do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.12/mm-x86_64-apple-darwin.tar.gz"
      sha256 "92ec52f7783950bcf1bac29212da99678af2706241b244af20b07b4eb1f190e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.12/mm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea48daa7f4d46d23789a9ed1cc064ac2eac3ce3ddb58b484325bbacd2dac1d59"
    end
    on_intel do
      url "https://github.com/loclv/mm/releases/download/release-v0.2.12/mm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0105ab7deb5d61b9d8cb675bf09d3f228661bae54a056a28967e9263b47d22a"
    end
  end

  def install
    bin.install "mm"
  end

  test do
    assert_match "mm - commit with an automatically generated message", shell_output("#{bin}/mm --help")
  end
end
